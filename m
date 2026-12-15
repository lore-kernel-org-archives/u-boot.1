Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB23606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0be/lpny;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BiJRlY2b
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 19A9D60897;
	Tue, 15 Dec 2026 13:19:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d4Uifk2WQZJs; Tue, 15 Dec 2026 13:19:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 55C63608AE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340787;
	b=A2DxLaIXNmmh4KJKDYf78zTRmBxu8gw4Yc1SK8CCSnTttAHFoeEvR3RJEvqqv3e1bH3D
	 QATTUdZeqY0QxF9/cE1m4Zhc75OW3tgyoL34yhS9PWBj32rl8bFUeimXPkziaPlMuG8Dz
	 Is6AjMZ8lB1Qpmz6H8HiKJTRZuS1+9SKhwhqdIfIBoomG9Qg4b1WygOFSaDYcFNb5HCdU
	 hCO/kXFG+gdjOFpzjbpJ2V/dX3/KSgyQS7Cf4z7f/S+FXl8H/nmeNRsm6kbaw6qtcoh+0
	 qHdfVurSUOX/2arNM4ry3BuB8ku2yxFIYroDdFum8hUhOQvHkRaQCqggEBWH0OczpTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340787;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=dMmZtzblh44DqfctFy0E+M0yGTrCmDGJ7aVUxHRfF78=;
	b=UZfVEwlowmwVkLTq2OxewB8ziUKF+M6r4emLz2+bpS57UrlyIJb+pfSrtdpKOvyumuRt
	 FP4wXQMjD5UOgtV/6B8t16DwaKelttwE92wdiV8GNf7tWrlZsR2ZDozUGitxBaht8XdIw
	 +oBGk8EV6PbKd5uMWlRT5/5+/J/jbtjgR7OnYJe4zVwMUyqlJVM0tHiBkrEKQFkmVdAq6
	 /pdhtj1LqRYBTzYTaylxZ2ynnbiL7ms12PB26hhH1a3dB3o6FTP6ukzvfQwl90cD96vAz
	 Hgl5mQncP2zayVZ/ftkz9tDRgEzaWR13+WFzUXWaVMm5vbNHc91MJXtP3aTe2sRhWjw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340787;
	bh=dMmZtzblh44DqfctFy0E+M0yGTrCmDGJ7aVUxHRfF78=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=0be/lpnyD7rY+ycDfoKw91iQv5jAtBB6Vw3GPEepE4Nzfi5/2NxCjEQiXfNqE13KG
	 v8ZCvSHItfmYRU3ujW6+Gw5Hfu6/G4fsNAcibYAOR60mIevonxVZMWsIryKJcmSWkp
	 3nPvkKeSBUThBHck+PeTHLpllHuJ43RTs/alGhf/UvcyEfHvOXpoff8LK90WveZ6eI
	 FIU4OB59GcPkYy6ZG4aSxPNtUfeh++yL3/eejPSKQAU9aA4rP8nxyZcG1gVNVibII3
	 FZWteKE8PIh8cUzYpqjoImCZeCpAAjXvJVpJ7MU+FBz6lGUWxBvlO1hr8jscnH3nmD
	 FTOxLWKmjbmtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 55C63608AE;
	Tue, 15 Dec 2026 13:19:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 40DEB13C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3E76880806
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uTxycEjSlatA for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7EB39809BD
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=BiJRlY2b
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7EB39809BD
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4894762433;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 33C531F00936;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340623;
 bh=dMmZtzblh44DqfctFy0E+M0yGTrCmDGJ7aVUxHRfF78=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=BiJRlY2bcCZDv/VfavILwlsn1NxbW/krTTWASBt7pnJiDTBN05HbyXP8CVVNeYVPf
 yQVVlrilgYVrlvWod8CMzfoCNTPEk+8tdjka1CrtuU6o4Y4qyBaIiy4uhtV4rLfoBS
 QiVGJHh6hKC3SEN8i4d4wzNYkrYybOtOtr0r0jQon4bXd0J+1whW9Ujd7mOCud2dgB
 mrqV5yeCBu3XVkksCpYRLVm/IE2cHEsFYl45U+Ox1BII/qcY3ASn/1r4+Vn7I01Bgh
 Z8L4NddcKRLvF0DZ2T+W89ij5R5tgteReZzw/Dqulxj56nPX1MncLdaqV6gCEKljeA
 ui7saAGzLdO9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6DB8954178;
 Tue, 15 Dec 2026 13:17:01 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:28 +0100
Subject: [PATCH v2 05/18] video: Add video_rgb_to_colour()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-5-1e92e78a87d6@protonmail.com>
References: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
In-Reply-To: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=3530;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=3dTa1jyjZuFrOlvykWEXZQaKjIkGngi1jquuVGqB0GU=;
 b=+LJf7E9mI7vXFsk05TE7FOl+KQ3WSE6kLJDwYTTbCI88lTQU47VOI4SWkUiES0V+qfAqWbzob
 Na39OKmadvrCUJCuZ0iVc2yNE8bvyN6zmwwpqCfT3LsOAvPLIpLyFeZ
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

video_index_to_colour() can only produce the sixteen console colours.
Split its pixel format conversion out into video_rgb_to_colour() so that
code which wants an arbitrary colour can get a value matching the
framebuffer format. The colour is passed as 0xRRGGBB, which avoids narrow
arguments and is the form expo uses.

Make video_index_to_colour() call it.

For an unknown pixel format only black and white are supported.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 drivers/video/video-uclass.c | 32 ++++++++++++++++++--------------
 include/video.h              | 10 ++++++++++
 2 files changed, 28 insertions(+), 14 deletions(-)

diff --git a/drivers/video/video-uclass.c b/drivers/video/video-uclass.c
index 22183d00d97..9eb8e3dcc59 100644
--- a/drivers/video/video-uclass.c
+++ b/drivers/video/video-uclass.c
@@ -333,31 +333,29 @@ static const struct vid_rgb colours[VID_COLOUR_COUNT] = {
 	{ 0x40, 0x40, 0x40 },  /* dark gray */
 };
 
-u32 video_index_to_colour(struct video_priv *priv, enum colour_idx idx)
+u32 video_rgb_to_colour(struct video_priv *priv, u32 rgb)
 {
+	const uint r = (rgb >> 16) & 0xff;
+	const uint g = (rgb >> 8) & 0xff;
+	const uint b = rgb & 0xff;
+
 	switch (priv->bpix) {
 	case VIDEO_BPP16:
 		if (CONFIG_IS_ENABLED(VIDEO_BPP16)) {
-			return ((colours[idx].r >> 3) << 11) |
-			       ((colours[idx].g >> 2) <<  5) |
-			       ((colours[idx].b >> 3) <<  0);
+			return ((r >> 3) << 11) |
+			       ((g >> 2) <<  5) |
+			       ((b >> 3) <<  0);
 		}
 		break;
 	case VIDEO_BPP32:
 		if (CONFIG_IS_ENABLED(VIDEO_BPP32)) {
 			switch (priv->format) {
 			case VIDEO_X2R10G10B10:
-				return (colours[idx].r << 22) |
-				       (colours[idx].g << 12) |
-				       (colours[idx].b <<  2);
+				return (r << 22) | (g << 12) | (b <<  2);
 			case VIDEO_RGBA8888:
-				return (colours[idx].r << 24) |
-				       (colours[idx].g << 16) |
-				       (colours[idx].b << 8) | 0xff;
+				return (r << 24) | (g << 16) | (b << 8) | 0xff;
 			default:
-				return (colours[idx].r << 16) |
-				       (colours[idx].g <<  8) |
-				       (colours[idx].b <<  0);
+				return (r << 16) | (g <<  8) | (b <<  0);
 			}
 		}
 		break;
@@ -369,12 +367,18 @@ u32 video_index_to_colour(struct video_priv *priv, enum colour_idx idx)
 	 * For unknown bit arrangements just support
 	 * black and white.
 	 */
-	if (idx)
+	if (rgb)
 		return 0xffffff; /* white */
 
 	return 0x000000; /* black */
 }
 
+u32 video_index_to_colour(struct video_priv *priv, enum colour_idx idx)
+{
+	return video_rgb_to_colour(priv, (colours[idx].r << 16) |
+				   (colours[idx].g << 8) | colours[idx].b);
+}
+
 void video_set_default_colors(struct udevice *dev, bool invert)
 {
 	struct video_priv *priv = dev_get_uclass_priv(dev);
diff --git a/include/video.h b/include/video.h
index 8e4c1544e56..27448a45cf4 100644
--- a/include/video.h
+++ b/include/video.h
@@ -211,6 +211,16 @@ enum colour_idx {
  */
 u32 video_index_to_colour(struct video_priv *priv, enum colour_idx idx);
 
+/**
+ * video_rgb_to_colour() - convert an RGB value to a pixel's internal format
+ *
+ * @priv	private data of the video device (UCLASS_VIDEO)
+ * @rgb		colour as 0xRRGGBB
+ * Return:	colour value, suitable for @priv->colour_fg / @priv->colour_bg
+ *		or video_fill()
+ */
+u32 video_rgb_to_colour(struct video_priv *priv, u32 rgb);
+
 /**
  * video_reserve() - Reserve frame-buffer memory for video devices
  *

-- 
2.56.1


