Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA49606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=i6ez7zZO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFuh/aPz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A720A80F41;
	Tue, 15 Dec 2026 13:19:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k17J5Iqv8D19; Tue, 15 Dec 2026 13:19:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6C5198108C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340783;
	b=ZtBs/qGDxaiCnvzRUcsM+xpAVQP5uu47JIHBix6ecny3zrOG2ILda0QDrgOGtmPdPuW2
	 XJiMdb0v9D+rYBggqbGu76JHBIhJR536pXGoeZUBu9+oZQWM63BY77hTnLHOa6nW4XZcs
	 gY3l42Fg4QkmfxZ8U9lf+GZ7TzFkHtxVjSzF4dIxEC4wJr6omP7a+cLgweshU7CJ/ljEc
	 P+8Gj/IB8pPLRnvCKMW24SV2ONluX+e895pjanZIKXI0RNhaa+h0izQBI4C9wzb2+pra6
	 XFL+re2zaJ+ge13idYRIa+s4TECIl7yyGM8CAz+XA3t+nHIy415CXuIjArYPy6h/y0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340783;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=DDdN5MBnizqEx26gUwS6Nklu6JnRg2hLW3gImHgyCLA=;
	b=lCIUgz0eXbL4AFtqFvxZ33itqhLbUDzR42AOBww/8cMqHzzvov4vbk4ckUw2ZTLlP7w/
	 ihpat0X5FfFrwk9zdZXJUgDeFBCjTcaafPP3+3Q28dBT+lzC2ztnDLWqLeOYiFUYVp8Ye
	 pSUIf/C/IxVOLZbvzv7iWUFFQd0RkdSgmG8r7ogTN6DHks9JNEgz80+uRiKnQKA0phXCe
	 waJhrM46V/zX+V/lXxU+PUhNdj8xTLYNs+2PuHFE5Mdo6+FR+G0xUTOap/zTtfRKMiP8y
	 Fxu1y7VGK7inCWbBFOubL/X4zREAiCvhSlnjh9isIboAfF4a3MwId6J/T5acKze7iDw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340783;
	bh=DDdN5MBnizqEx26gUwS6Nklu6JnRg2hLW3gImHgyCLA=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=i6ez7zZO/fRtNAx0c5LQRK8Ox7mRwUq7GpL7pyYOXKSlyH6QRECwznB2cXnn+3OJc
	 9uRQlnKgQvBo1J/seupZc/klFBZCtPWjpp1cUu9gbJjUT35V0hgbecCBO8e/JcT3Pj
	 XPzBTAv/ZeY5r8CfOjPBIVKmO0A5RN85ZJRpHgPuI3oJMQ7r8thxlyxghWPznriFBH
	 2eqJhBhzt7rPSIGqze9v89DDOPTYI1Cwh0P14dawZf1g317NgnjvknXw25T969X2ok
	 VpWZlDY3opvPregl3+Jc576Li5zBb1D9FoZGPCCnTKJylKHuGE/zUi+fWBAnFZNo16
	 h1RvLEBBtHkew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C5198108C;
	Tue, 15 Dec 2026 13:19:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AE798F3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 915E040594
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p-tKyGxv5Glf for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9E057403DE
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=IFuh/aPz
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9E057403DE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E495660176;
 Tue, 15 Dec 2026 13:17:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id F33111F00936;
 Tue, 15 Dec 2026 13:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340621;
 bh=DDdN5MBnizqEx26gUwS6Nklu6JnRg2hLW3gImHgyCLA=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=IFuh/aPz1NfABcpi/8yhcodnmWkMU8kpCKTLY/qEtMHEsT6Rs94Sra5MZdbzqBmie
 XpBiksF920PBH8wQidFCFThjOu2x3K6c1Dua+mxcg+u7FPDfuQKL5NKL4T9bujkspT
 SrsOdqH01qrH8LWgXEoJtwifYSYAjaopYm2Pg9DCwUVu/EydtHIMQysNaW05cMFJEF
 oas1G47mPDxjvxNVJhKocHfLwhvulvUg9PLuQ/MWnbA5TIVkc8CBZ5wgRfnA1flJaq
 FOD0/zZ3UwhUO4fv4HobeNqweDQmJAUr5jg02+jR+kffSBpT4/jWmv8xVLzMAiKXI/
 N8HA2l3/Y6+Tw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5420F54164;
 Tue, 15 Dec 2026 13:17:00 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Subject: [PATCH v2 00/18] expo: Add menu section headers, wrap-around and
 colour control
Date: Tue, 15 Dec 2026 14:16:23 +0100
Message-Id: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNSw6CQBAFr2J6bZuZCUJ05T0Mi/k00gZoMgMEQ
 7i7gGuXldSrt0CiyJTgflog0sSJpdvAnE/ga9u9CDlsDEaZXCtdoMuQ5l7QSyNjTEje2XCtggv
 WwrbqI1U8H8Vn+eM0ujf5Yc/sRs1pkPg5Lie9e//rk0aFWXGzXuVU5Jl59FEG6VrLzcVLC+W6r
 l9+IpD7xQAAAA==
X-Change-ID: 20261017-b4-expo-colours-ecbad5fdbdaa
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=3356;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=w5MnrSlFkkia+NEoCLW7aCwEZYi2J8SNXLC39pTNMhE=;
 b=TYc9UgJXtg5zmu2Bn8G9b568lUFEop05N8Kh0JGWnmI2jfljChTwbYRDv+0L6cPkBg227rKPv
 ivTQTFqL1ZlCuNO2L81PZnLR8s2gs0fGk31LC2RVH9/GuksYOGvRbXG
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
X-Mailman-Approved-At: Tue, 15 Dec 2026 13:19:13 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series extends expo with a few things a menu-driven UI needs:
- section headers in menus
- optional wrap-around when moving past the first or last item
- control over colours

Colours can be set for the background, the highlight, boxes and text objects
including RGB values via a new video_rgb_to_colour() helper.

Each change is opt-in and leaves existing behaviour unchanged, and each
comes with a unit test in test/boot/expo.c. Drawing and layout also follow
the rotation of the display, and the new calls are described in
doc/develop/expo.rst.

These are prerequisites for the phone boot menu which I sent earlier and am
currently refactoring to use expo. So it's split out here to ease review:

https://lore.kernel.org/all/NlOWu7YfEood1y_dXWzpWRLsMbAPbeVaGxRJ2tfzoYVnA_cNMxZgfBlUX3nZMgiuOPjZanYAWFkYQjn14S487oMfoRpmTcAaiNKg7jcWf08=@protonmail.com/

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
Changes in v2:
- Put the menu patches first, then the colour patches
- Add video_rgb_to_colour() taking 0xRRGGBB, so no separate helper is needed
- Use vidconsole_push_colour() for text and highlight colours
- Use a single colour type and value for text, instead of two flags
- Add menu_step() in the headers patch, reject a key ID on a header
- Test the framebuffer contents and add tests for the text colour
- Only touch the video device's background when expo has one set
- Describe the colour calls in expo.rst
- Add a patch so that boxes and highlight bars follow the display
  rotation as on a landscape panel used as a portrait screen
- Test that the layout uses the rotated display size
- Check memory use in the background colour test
- Link to v1: https://patch.msgid.link/20261017-b4-expo-colours-v1-0-479ac06e7642@protonmail.com

---
Petr Hodina (18):
      expo: Add section headers to menus
      test: expo: Add a test for menu section headers
      expo: Allow menus to wrap around
      test: expo: Test menu wrap-around
      video: Add video_rgb_to_colour()
      expo: Allow a text object to have its own colour
      test: expo: Test a text object with its own colour
      expo: Allow a text object to have an RGB colour
      test: expo: Test a text object with an RGB colour
      expo: Allow a box to have its own colour
      test: expo: Test a box with its own colour
      expo: Allow the highlight colours to be set
      test: expo: Test setting the highlight colours
      expo: Allow the background colour to be set
      test: expo: Test setting the background colour
      expo: Take the display rotation into account when drawing
      test: expo: Test the layout with a rotated display
      doc: expo: Describe the colour calls

 boot/expo.c                  |  49 +++-
 boot/scene.c                 | 129 ++++++++++-
 boot/scene_menu.c            |  75 ++++++-
 doc/develop/expo.rst         |  28 +++
 drivers/video/video-uclass.c |  32 +--
 include/expo.h               | 114 ++++++++++
 include/video.h              |  10 +
 test/boot/expo.c             | 518 +++++++++++++++++++++++++++++++++++++++++++
 8 files changed, 915 insertions(+), 40 deletions(-)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261017-b4-expo-colours-ecbad5fdbdaa

Best regards,
--  
Petr Hodina <petr.hodina@protonmail.com>


