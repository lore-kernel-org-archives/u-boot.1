Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E166606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Hn47qiFu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITlc4GgK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E537360680;
	Sat, 19 Dec 2026 14:10:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zGuZRkaHdvLo; Sat, 19 Dec 2026 14:10:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C35FE60664
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689445;
	b=e+DGp1VwwKCfMOUssN7L+mdlrXsgCIY5aTkXc4959coNqMp6nmFbyPOVBXUJn68dmc89
	 lIXpBpMZvjB3aWfSbkaS6gPZB7iDEoomqI1WyUiuqRpXwClbPfoR8JieoxENrpeAmJ3Jf
	 AibZxpIznhoMSbBpr4l16EaET3FzwAEN7k/ilDQKjPvorB2kUhU1Tw9X/BT2tx2Z6QH+1
	 DrVV6UGIIoUM1uawVUsmFK8nLT6K7hDut64FCrO8yjovfN65O6A+Ujj2YHtDKSXFZCgCD
	 VIwEGaT8tPCdmCo6YjZBGDZ1l3dBh8CUqNBpeROXsMTHx7GJXJFdSefjJHanXcc+30w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=NTU3X6MwbSEMuzl1Pc5WNU4hA0WpUkHzVRwC1vM4Ea4=;
	b=d6yI60KcZxzfbkPSxd61vzyz/u6t3XZhABYV8e2oOJuZAiK3MJbN1u4sfIuJ8boiqS1X
	 TVe+9zUnLqaaeYoKrsbYHQj/S2GHy/mPoKUjcpeYSW9c4Gg9DQ5dX5z852/pV13c2LD4N
	 cIJL6fdGhKgRRMPt8TEfE2WVqZqDD6y8qyf9pS/rpYNMqKxnHJ9GkLx0jH/e37X+d4q/4
	 OVy163B/MDsQDOQ79fA05sc4KXzLKNGYPLkcewVKVQwL3ZzAC6ZHLuF6KWrmQBj8GE3yq
	 2GcOlABE1oFU1/OKbZPfMnNO2obVg/7zCWzT2mrKYWwu0TIPpp6Hf/K7LpRfPYMcYNA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689445;
	bh=NTU3X6MwbSEMuzl1Pc5WNU4hA0WpUkHzVRwC1vM4Ea4=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=Hn47qiFuKFvF+nGr62x8rhj6n1Pho1uIZj7Oc0xSbnKY9Q+Be62PAuieCYCL7jXIp
	 pW0V2w0n2BwzPz+2CqnWAYXdcbDjarqaYr3wvRMiOhunXt1Pt+To3b/YU7zm2tUsc1
	 xu3IA7S5oGlC6vILu8zmZCOXFGRUvAWaIICjwmr2cPyz0oi0abS0R5ZKJ42yR5u451
	 4O0imj0CCgiSJW3a/qxefqiaeBGwqPWOP5pMZFTgLF37C2KJ7QLTO+euqz3ZAoAp8P
	 2aHOOYN8s0+37ryN1KNItLpUR5Y9E5zMFuEZx0ZpVvhxzCBbg0odf06okgwu++4Sod
	 9bfU8LjaOn+rA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C35FE60664;
	Sat, 19 Dec 2026 14:10:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 495EA3499
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3B03340063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8kVBgGtr0Nsp for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2DD4C4007C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ITlc4GgK
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2DD4C4007C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D1D5461815;
 Sat, 19 Dec 2026 09:59:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E42A61F000DA;
 Sat, 19 Dec 2026 09:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674368;
 bh=NTU3X6MwbSEMuzl1Pc5WNU4hA0WpUkHzVRwC1vM4Ea4=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=ITlc4GgKD/6nJNUzCv91rXsg0MYVDSZ7mziIPASbkQBUYuXzgTLega/Ywu//kXLnN
 MBwytP3PI6ptC4WmHf9iwXyyT4ZoruEnuaO6o5hS6Y/nPx+s3kIBlYe0jM72mOAnrH
 r5zEj53tA2h3eKX2E9fDyhGURrwk4yZS47fvcZ3eGGsHV6MWFbqZVkojy6FEBQSaDK
 Z6C3SM6m69JzRfSyPhtmyIQIIrLSeGs0ejN4+Smfn3226SyPGU0Smx2eNxYHur892S
 PFgl5/EjSwG8WKBfFFNHi7GIblTjQbabTfsJ8JMcmvkWW+zYRtm/G7EYoq1bh1YsgT
 +W0pDv1V8yMaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 45683557B9;
 Sat, 19 Dec 2026 09:59:27 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Subject: [PATCH v3 00/19] expo: Add menu section headers, wrap-around and
 colour control
Date: Sat, 19 Dec 2026 10:59:18 +0100
Message-Id: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNSw6CMBgE4KuQrq2hFVpw5T2Miz5+pAYoaaHBE
 O5uiwsXxOUkM9+syIMz4NE1W5GDYLyxQwyXU4ZUK4YnYKNjRjSnjOSEY1lgWEaLle3s7DwGJYU
 uGy21ECiuRgeNWXbx/vhmP8sXqCkxqdEaP1n33i8DSb3/eiA4xwWvhcoZcFbQ2+jsZIdemO6sb
 I/SRaA/hJLyiNCIEKgp8EpUXLMDsm3bBzI2TMEKAQAA
X-Change-ID: 20261017-b4-expo-colours-ecbad5fdbdaa
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, Simon Glass <sjg@chromium.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=3682;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=RQl7U0vEt3fmnvU1f3phpgJe3+zrarQWm0nt95r7Vw0=;
 b=qP5Qipegp+hRJOC4QkYKUYh3xCGHoiWi29UDkOZaww+UcFELkjkTyZLE8hCH/qwSd8yuAIt4v
 vi3NZWvq0ZgCK7p9/0BJbpUxVvu/LXUhDgOp86DQGFK2sq2GSYoJGoW
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
X-Mailman-Approved-At: Sat, 19 Dec 2026 14:10:38 +0000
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Changes in v3:
- maintainers: add an EXPO entry covering the core expo code, builder,
  scenes, tests and documentation, adding myself as maintainer
- Link to v2: https://patch.msgid.link/20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com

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
Petr Hodina (19):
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
      maintainers: Add EXPO entry

 MAINTAINERS                  |  11 +
 boot/expo.c                  |  49 +++-
 boot/scene.c                 | 129 ++++++++++-
 boot/scene_menu.c            |  75 ++++++-
 doc/develop/expo.rst         |  28 +++
 drivers/video/video-uclass.c |  32 +--
 include/expo.h               | 114 ++++++++++
 include/video.h              |  10 +
 test/boot/expo.c             | 518 +++++++++++++++++++++++++++++++++++++++++++
 9 files changed, 926 insertions(+), 40 deletions(-)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261017-b4-expo-colours-ecbad5fdbdaa

Best regards,
--  
Petr Hodina <petr.hodina@protonmail.com>


