/*
 * Bootstrap Image Gallery JS Demo 3.0.0
 * https://github.com/blueimp/Bootstrap-Image-Gallery
 *
 * Copyright 2013, Sebastian Tschan
 * https://blueimp.net
 *
 * Licensed under the MIT license:
 * http://www.opensource.org/licenses/MIT
 */

/*jslint unparam: true */
/*global window, document, blueimp, $ */

var gallery1 = {
    text: "These are from a series where I posted a new image (almost) everyday for a year.",
    qstring: { photoset_id: '72157633712996714' }
};

var gallery2 = {
    text: "These are from a ongoing series of recreations of classic works of art. (NSFW)",
    qstring:
        {
            photoset_id: '72157633869473565',
            auth_token: '72157644088644031-7bc8b7f3aeaff4d0',
            api_sig: '1c9632003e97958c9146cac93ce439c3',
            api_key: 'f39257309da880528f6f5040182b074d'
            // api_key=&photoset_id=72157633869473565&format=json&nojsoncallback=1&auth_token=&api_sig=
        }
};

var gallery3 = {
    text: "These are from a series shooting a rock band.",
    qstring: { photoset_id: '72157634098149340' }
};

var gallery4 = {
    text: "These are some of my work posing models.",
    qstring: { photoset_id: '72157643726023304' }
};

var gallery5 = {
    text: "Old photos taken on film cameras and scanned from prints.  Many were taken at performances of The Rocky Horror Picture Show, as the actors performed in front of the film.",
    qstring: { photoset_id: '72157644061821541' }
};



$(function () {
    'use strict';

    ChooseGallery(location.hash);

    $('#tabGallery a').click(function (e) {
        e.preventDefault();
        var $this = $(this);
        $this.tab('show');
        ChooseGallery($this.attr("href"));
    });

    $('#borderless-checkbox').on('change', function () {
        var borderless = $(this).is(':checked');
        $('#blueimp-gallery').data('useBootstrapModal', !borderless);
        $('#blueimp-gallery').toggleClass('blueimp-gallery-controls', borderless);
    });

    $('#fullscreen-checkbox').on('change', function () {
        $('#blueimp-gallery').data('fullScreen', $(this).is(':checked'));
    });

    $('#image-gallery-button').on('click', function (event) {
        event.preventDefault();
        blueimp.Gallery($('#links a'), $('#blueimp-gallery').data());
    });

});

function ChooseGallery(which) {
    switch (which) {

        case '#art':
            $("#tab-art a").tab('show');
            LoadGallery(gallery2);
            break;

        case '#rock':
            $("#tab-rock a").tab('show');
            LoadGallery(gallery3);
            break;

        case '#models':
            $("#tab-models a").tab('show');
            LoadGallery(gallery4);
            break;

        case '#film':
            $("#tab-film a").tab('show');
            LoadGallery(gallery5);
            break;

        case '#photo365':
        default:
            $("#tab-photo365 a").tab('show');
            LoadGallery(gallery1);
            break;
    }
}




function LoadGallery(gallery) {
    // Load demo images from flickr:

    $("#desc").text("Loading Gallery....");

    var data ={
        method: 'flickr.photosets.getPhotos',
        api_key: 'e4adfb18997177ac188a05fbdf4b3c82', // '1f2f505b3efc53c4eb698d1e71fdff62', 
        photoset_id:1,
        nojsoncallback: 1,
        format: 'json'
    };

    $.extend(data, gallery.qstring);

    $.ajax({
        url: (false? //   window.location.protocol === 'https:' ?
                'https://secure' : 'https://api') +
                '.flickr.com/services/rest/',
        data: data,
        dataType: 'json',
        cache:true,
        jsonp: 'jsoncallback'
    }).done(function (result) {
        var linksContainer = $('#links'),
            baseUrl;
        linksContainer.html("");
        // Add the demo images as links with thumbnails to the page:
        $.each(result.photoset.photo, function (index, photo) {
            baseUrl = 'http://farm' + photo.farm + '.static.flickr.com/' +
                photo.server + '/' + photo.id + '_' + photo.secret;
            $('<a/>')
                .append($('<img>').prop('src', baseUrl + '_s.jpg'))
                .prop('href', baseUrl + '_b.jpg')
                .prop('title', photo.title)
                .attr('data-gallery', '')
                .appendTo(linksContainer);
            $("#desc").text(gallery.text);

        });
    });
}

