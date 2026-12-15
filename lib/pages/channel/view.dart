import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../shared/helpers.dart' show daysAgo;
import '../../shared/widgets.dart' show ThumbnailImage;
import './model.dart';

class ChannelView extends StatefulWidget {
  final ChannelViewModel model;
  final int? channelId;
  const new({super.key, required this.model, required this.channelId});

  @override
  State<ChannelView> createState() => _ChannelViewState();
}

class _ChannelViewState extends State<ChannelView> {
  late final TextEditingController _authorController;
  late final TextEditingController _imageUrlController;
  late final TextEditingController _categoryController;

  @override
  void initState() {
    super.initState();
    _authorController = TextEditingController(text: widget.model.author);
    _imageUrlController = TextEditingController(text: widget.model.imageUrl);
    _categoryController = TextEditingController(text: widget.model.categories);
    widget.model.addListener(_onViewModelChange);
  }

  @override
  void dispose() async {
    _authorController.dispose();
    _imageUrlController.dispose();
    _categoryController.dispose();
    widget.model.removeListener(_onViewModelChange);
    super.dispose();
  }

  void _onViewModelChange() {
    if (widget.model.snackMessage.isNotEmpty) {
      if (widget.model.snackMessage.contains('deleted')) {
        widget.model.clearSnackMessage();
        context.go('/');
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(widget.model.snackMessage)));
        widget.model.clearSnackMessage();
      }
    }
    if (_authorController.text != widget.model.author) {
      _authorController.text = widget.model.author ?? '';
    }
    if (_imageUrlController.text != widget.model.imageUrl) {
      _imageUrlController.text = widget.model.imageUrl ?? '';
    }
    if (_categoryController.text != widget.model.categories) {
      _categoryController.text = widget.model.categories ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final labelStyle = TextStyle(color: Theme.of(context).colorScheme.primary);
    return FutureBuilder(
      future: widget.model.load(widget.channelId),
      builder: (context, snapshot) {
        return snapshot.hasData
            ? Scaffold(
                appBar: AppBar(
                  leading: IconButton(
                    icon: Icon(Icons.arrow_back_ios_new_rounded),
                    onPressed: () async {
                      // await widget.model.update(_channel);
                      if (context.mounted) context.go("/");
                    },
                  ),
                  actions: [
                    TextButton.icon(
                      icon: Icon(Icons.delete),
                      label: Text('cancel'),
                      onPressed: () => widget.model.unsubscribe(),
                    ),
                  ],
                ),
                body: SingleChildScrollView(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // channel thumbnail
                      ListenableBuilder(
                        listenable: widget.model,
                        builder: (context, _) {
                          return GestureDetector(
                            onTap: () {
                              launchUrl(
                                Uri.parse(widget.model.channel?.link ?? ''),
                              );
                            },
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                ThumbnailImage(
                                  widget.model.channel?.image,
                                  height: 150.0,
                                  width: double.maxFinite,
                                  opacity: 0.25,
                                ),
                                Text(
                                  widget.model.channel?.title ?? '',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight(900),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // author
                          Focus(
                            child: TextFormField(
                              controller: _authorController,
                              decoration: InputDecoration(
                                label: Text('author', style: labelStyle),
                                border: InputBorder.none,
                              ),
                            ),
                            onFocusChange: (value) {
                              if (!value) {
                                widget.model.update({
                                  'author': _authorController.text,
                                });
                              }
                            },
                          ),
                          // image url
                          Focus(
                            child: TextFormField(
                              controller: _imageUrlController,
                              decoration: InputDecoration(
                                label: Text('image url', style: labelStyle),
                                border: InputBorder.none,
                              ),
                            ),
                            onFocusChange: (value) {
                              if (!value) {
                                widget.model.update({
                                  'image_url': _imageUrlController.text,
                                });
                              }
                            },
                          ),
                          // categories
                          Focus(
                            child: TextFormField(
                              controller: _categoryController,
                              decoration: InputDecoration(
                                label: Text('categories', style: labelStyle),
                                border: InputBorder.none,
                              ),
                            ),
                            onFocusChange: (value) {
                              if (!value) {
                                widget.model.update({
                                  'categories': _categoryController.text,
                                });
                              }
                            },
                          ),
                          // podcast
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('podcast', style: labelStyle),
                              ListenableBuilder(
                                listenable: widget.model,
                                builder: (context, _) {
                                  return Switch(
                                    value: widget.model.isPodcast,
                                    onChanged: (value) {
                                      widget.model.update({
                                        'is_podcast': value,
                                      });
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                          // // has content
                          // Row(
                          //   crossAxisAlignment: CrossAxisAlignment.center,
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [
                          //     Text('episode has content', style: labelStyle),
                          //     ListenableBuilder(
                          //       listenable: widget.model,
                          //       builder: (context, _) {
                          //         return Switch(
                          //           value: widget.model.hasContent,
                          //           onChanged: (value) {
                          //             widget.model.update({
                          //               'has_content': value,
                          //             });
                          //           },
                          //         );
                          //       },
                          //     ),
                          //   ],
                          // ),
                          // episode list
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: widget.model.episodes.length,
                            itemBuilder: (_, index) {
                              final episode = widget.model.episodes[index];
                              return ListTile(
                                title: Text(
                                  daysAgo(episode.published),
                                  style: TextStyle(
                                    fontWeight: FontWeight.w300,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .secondary,
                                  ),
                                ),
                                subtitle: Text(episode.title ?? ''),
                                visualDensity: VisualDensity.compact,
                                trailing: ListenableBuilder(
                                  listenable: widget.model,
                                  builder: (context, _) {
                                    return IconButton(
                                      icon: Icon(
                                        episode.hidden == true
                                            ? Icons.visibility_off_rounded
                                            : Icons.visibility_rounded,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .tertiary,
                                      ),
                                      onPressed: () =>
                                          widget.model.showHideEpisode(episode),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              )
            : Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(),
                ),
              );
      },
    );
  }
}
