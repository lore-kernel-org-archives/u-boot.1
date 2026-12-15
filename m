Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CAE606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TirrlAbo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRZRc6Si
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 42FDF80FAA;
	Tue, 15 Dec 2026 13:20:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o4DsGp_A-Yei; Tue, 15 Dec 2026 13:20:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7E2C3811F0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340811;
	b=TSHYzlG0sXtUK+nMWYPSDxqCERGRhjzzYNITv0hPsMNqw/RAKljCzukLrA2j5axjVQuy
	 n7rlsIriRqUnMngZLWQgMaMl3Ji+igB2Gti5SDURHGfhTKZ1y2GNg1MCV8dI25ZXjLYoT
	 jxq+MHdotfHT2SRb0vUFn8AMSFq2wLfeYvFgVehxotCGD+6HaAgku7vuFFDiFFrF0DIMF
	 pD/UcoGp3U/b1bt8PFI+R6QLx3MjTe5BnS7mUn02oGNLA3R3ymZbFnm1CzZ8+S+g+uxJC
	 E2GOI7x3KFwpUbLg/AAb9A0cIIB7U1l5j0u1MJaNaakzEqifOCWwUZ4ald8EJGquzgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340811;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Pd7pkPUCMIc3ruhDViFLGaDPa+gmyax3TqABlCfuO0o=;
	b=Eee1J3ED9Tk8u3D6LoNf4i7QcRTYsbfScrnOs6l3+0Jc6GAawBwn25l5YP7H3IuDVGwl
	 QT7Ml2X41PdjQw4tc1Rln3RCmun49Ghz3pEImRnddn8ejM91exswsy5qv956rCy9bajhI
	 p3cYUepBZkw+Vmh3OEwwMroWibxxrt2iTPhzCHjFeRNGyJKd4UekAhbsX0sZMXy9CWQAb
	 4QYanggtr7MTj23htLuiUAaBOST46VMIPMbycWvGJK2LpAAfMW60yfxfuWQlWrzQdwPxA
	 h6VwE7sWvjHgCfi2R+gR2QUURXmLhMHkVOptn90H71qM8+I6F4jU+tBSpDYfPOlWmzQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340811;
	bh=Pd7pkPUCMIc3ruhDViFLGaDPa+gmyax3TqABlCfuO0o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=TirrlAboh1GAREvFKFMsjPRbcBHzqe+hT8SAoEJtspB36eZ0EAymro3fn8ADrLYri
	 rrcH2N2ZyrA/qeIBiGgR/iCdmvviM5Ld6tfYZqePCaalRlHpUA7yNqOsqpmPlwBpix
	 w7OROwxSLR4QspsNsObuW4mJXk7NMAuoPKc/Rg0tLULGbu24rJAK9iv8uzsi54Fo3J
	 0/l/9zAuYcMgqEppJTIQGFMIgaQ6c4xPCgN0GS8S4qwAbLU6X1QlgutMThFXttRq9d
	 GB+6jE8jJtCX5FZPGEKFTHc/HbrE9mhmjWvykc6twZpli8nHUc6p+3XkIYQaBu3QPD
	 bsvvb/gaqvp0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E2C3811F0;
	Tue, 15 Dec 2026 13:20:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 29DF8105
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0CC9E40ADE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EqsPKdMt-G4A for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 18D6D40AD0
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=IRZRc6Si
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 18D6D40AD0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6E0E362436;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 35DAD1F0156B;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340623;
 bh=Pd7pkPUCMIc3ruhDViFLGaDPa+gmyax3TqABlCfuO0o=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=IRZRc6SiduCMQyeutF4PLLUBdZlMS3xDmFJdeAPdry8LFUy4xnKAMD/tJ24+cfGfA
 3MA0IRyezHsLdV/8h3w8Qf6vnlrYhlA/75V8RuR1KWdjSrKg3AxH5xNPkv/+nP+oBy
 mGyOlWDJ+lKvAgW4PaO5SPzZaUJPuHKQxhfgDyFEMCu0O+P4qPXdU5FmD0kaip0MIc
 YlTKXvdTXYBqY2tdeJZe2tYi7eAgwfHZx+jhsxKQHPYIHp4onFvRSSex1m/qB0Bi8t
 4oex2u0oNPr5iBoHdVJzzDokC445uypzHmqp69/o6ITmdzAKbiasJMEEiDcSj03elq
 vV/F2kExGPjUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A27FB5417C;
 Tue, 15 Dec 2026 13:17:01 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:29 +0100
Subject: [PATCH v2 06/18] expo: Allow a text object to have its own colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-6-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=4118;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=qHPw+d3tVskX11CM+5gBwBSHSdN/KiuAWWu25DIN6Ok=;
 b=ey6BxnA/IUUwmsogywUNhwBVu+3L22rfyG8IQL0sbCnE+ftDnrkpii7H1MMVKyekdKfR2ptax
 DDzhn6OGFjiBNif5lzRayb8409/bKDqWu/ESermWfh2KQG4+ZlUanlU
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Add scene_txt_set_colour() to draw a text object in a chosen foreground
colour, on the normal background.

The colour is applied with vidconsole_push_colour(), keeping the
background as it was. While the object is highlighted it keeps the
reverse-video bar.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 boot/scene.c   | 21 ++++++++++++++++++++-
 include/expo.h | 28 ++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/boot/scene.c b/boot/scene.c
index fa8f540bfb0..9babd765b9f 100644
--- a/boot/scene.c
+++ b/boot/scene.c
@@ -245,6 +245,19 @@ int scene_txt_set_font(struct scene *scn, uint id, const char *font_name,
 	return 0;
 }
 
+int scene_txt_set_colour(struct scene *scn, uint id, enum colour_idx colour)
+{
+	struct scene_obj_txt *txt;
+
+	txt = scene_obj_find(scn, id, SCENEOBJT_TEXT);
+	if (!txt)
+		return log_msg_ret("find", -ENOENT);
+	txt->gen.colour_type = SCENECOL_INDEX;
+	txt->gen.colour = colour;
+
+	return 0;
+}
+
 int scene_obj_set_pos(struct scene *scn, uint id, int x, int y)
 {
 	struct scene_obj *obj;
@@ -526,6 +539,7 @@ static int scene_txt_render(struct expo *exp, struct udevice *dev,
 	enum colour_idx fore, back;
 	struct scene_obj_dims dims;
 	struct scene_obj_bbox bbox;
+	bool tinted = false;
 	const char *str;
 	int ret;
 
@@ -561,6 +575,11 @@ static int scene_txt_render(struct expo *exp, struct udevice *dev,
 		video_fill_part(dev, x - inset, y,
 				obj->bbox.x1, obj->bbox.y1,
 				vid_priv->colour_bg);
+	} else if (gen->colour_type != SCENECOL_NONE) {
+		tinted = true;
+		vidconsole_push_colour(cons, gen->colour, back, &old);
+		/* only the foreground is changed */
+		vid_priv->colour_bg = old.colour_bg;
 	}
 
 	mline = alist_get(&gen->lines, 0, typeof(*mline));
@@ -592,7 +611,7 @@ static int scene_txt_render(struct expo *exp, struct udevice *dev,
 		vidconsole_set_cursor_pos(cons, x, y);
 		vidconsole_put_stringn(cons, str + mline->start, mline->len);
 	}
-	if (obj->flags & SCENEOF_POINT)
+	if ((obj->flags & SCENEOF_POINT) || tinted)
 		vidconsole_pop_colour(cons, &old);
 
 	return 0;
diff --git a/include/expo.h b/include/expo.h
index 46eb6b8e833..4d5d8b2a4cc 100644
--- a/include/expo.h
+++ b/include/expo.h
@@ -12,6 +12,7 @@
 #include <dm/ofnode_decl.h>
 #include <linux/bitops.h>
 #include <linux/list.h>
+#include <video.h>
 
 struct udevice;
 
@@ -346,12 +347,25 @@ struct scene_obj_img {
 	char *data;
 };
 
+/**
+ * enum scene_colour_t - how an object's colour is specified
+ *
+ * @SCENECOL_NONE: Use the default colour
+ * @SCENECOL_INDEX: Use a console colour, enum colour_idx
+ */
+enum scene_colour_t {
+	SCENECOL_NONE,
+	SCENECOL_INDEX,
+};
+
 /**
  * struct scene_txt_generic - Generic information common to text objects
  *
  * @str_id: ID of the text string to display
  * @font_name: Name of font (allocated by caller)
  * @font_size: Nominal size of font in pixels
+ * @colour_type: How @colour is to be interpreted, SCENECOL_NONE for default
+ * @colour: Foreground colour to use, depending on @colour_type
  * @lines: alist of struct vidconsole_mline with a separate record for each
  *	line of text
  */
@@ -359,6 +373,8 @@ struct scene_txt_generic {
 	uint str_id;
 	const char *font_name;
 	uint font_size;
+	enum scene_colour_t colour_type;
+	uint colour;
 	struct alist lines;
 };
 
@@ -805,6 +821,18 @@ int scene_txt_set_font(struct scene *scn, uint id, const char *font_name,
 int scene_txted_set_font(struct scene *scn, uint id, const char *font_name,
 			 uint font_size);
 
+/**
+ * scene_txt_set_colour() - Set the foreground colour of a text object
+ *
+ * The colour is ignored while the object is highlighted.
+ *
+ * @scn: Scene to update
+ * @id: ID of text object to update
+ * @colour: Foreground colour to use
+ * Return: 0 if OK, -ENOENT if @id is not a text object
+ */
+int scene_txt_set_colour(struct scene *scn, uint id, enum colour_idx colour);
+
 /**
  * scene_obj_set_pos() - Set the postion of an object
  *

-- 
2.56.1


