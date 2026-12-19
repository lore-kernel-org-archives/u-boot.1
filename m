Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FD3606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=meVOfthQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHS0569S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F34360681;
	Sat, 19 Dec 2026 14:11:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id httB-gqR_G0F; Sat, 19 Dec 2026 14:11:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9BE40606D5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689464;
	b=ei9n+fzltL7bZ8Q74J3WcPQeZYrbg/Cewg4rPsiPlaTM7sTQqhkFyiUb0X33UlP4SqXf
	 SG6LGP4koFMF0Rurukqbk5yHrEi6Ldt8jgBQOInAQVASmmel32as5XsCLMEDo4E5n6LbY
	 4Wn2n32BkPeYaRv4Df06lARflk1fps5eEQTaBrCHIBnsv7OtcycR+Y20Ywzibj+aODUQo
	 13Mtoa97j7Rj9Z0C2gK6l4aGlOPrgYfzuuu96GSvuaISz5p3R+UInydkBZvngPmgYyXmO
	 FBFNlON8NrVPw1Q6GSAAEd0c0qdFiILjb6OJ6tTt8vz+aqg+o9WXli0ka1cCOhc3Y0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689464;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=MoXOJptM2F+X0lfECYOyE4mxljeujxJQPuataY2JONQ=;
	b=MTAxooOGlxCX7s8ymEvk/0HR50yquzouBOlYGNmZUauFnyEnTa2RW3ue932ifURHkm0t
	 JT9FAUxEezldrGUr1+wCsJZaB36t7fLN+ZEV3BGhh/sMegjil5YtNp/hVimQhzJPBxNck
	 H/RzAVIpLtJdBYWM6VdQKAepW8Mrnclr/VeWthbB6lnNkqtF0ONz+7zPyAY064zXl2dhZ
	 MwbdxScY96QZCXkv10oqg+kyIezTN1Xn0NRNWJGG9B7pb5jJxudirMwfTQneiVwI46RMo
	 q+t5puK+jJxFlUFbVZaiRWdOF513K2ouBF4+WBg+++BldErGfiwzrQpeHmLwsVCHzbQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oHS0569S;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689464;
	bh=MoXOJptM2F+X0lfECYOyE4mxljeujxJQPuataY2JONQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=meVOfthQ7MMi0bfO7yr2nl1vukEN5y9E3oP47qxyGYxNv9KAi+R9G2KG3cyjtgryw
	 Rk9di7xjaj2AQHz8SZkyhP7o7I1bZ6F8WsLjzAPCTxC9hKU70rVbSMtXqqJPIn1EYk
	 BNDi80uZ3Lc7eTJx+WtTEKCaObJUteiC6lIu4QftYHET/gJAPFLDfeFv2teE91SDnF
	 oUZX2KeEOk18xE3DsRGjLkZjjN2nKFdrnmZFYLb5PMjlPhp91iKhKck/JUL2D1tQEi
	 Yb3qbYh0yl6Lm5YiE4SZoTXCol4AgdNldAuYl7qlbs17fsEXh079WQVd65lrCzsUe+
	 N1qolo2LdVHJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9BE40606D5;
	Sat, 19 Dec 2026 14:11:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5824F1A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3EC0B6068A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 05XZXNJoLyhq for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 61AFC60697
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=oHS0569S
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 61AFC60697
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 29C02618DA;
 Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 621581F000DC;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674371;
 bh=MoXOJptM2F+X0lfECYOyE4mxljeujxJQPuataY2JONQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=oHS0569ShsU9uSDA/Y7Iy2jpv/eCACoDnHhiAQYJClXEhLfJY02KzGSRU0k8oWaNq
 xpKwSyNt1ZXLKxFh6R/AeU7YLKtjlnM26W4Yvcj7tcdl9vTYVbRMc0Xi9ndFHcxTyJ
 OQ2ShN4ITQJyCJf2++ptlAXIYuuN49Rn+/YZFoEJ8gsWSUE/p8zBE4SoGIy3hWAvUf
 bu9WXjeGT9YMMR61xNvJgYHhbtRjt1v6ZyP9F3zdTFOTzls+6L+AekMvcbq4RQIfCx
 OhyC9TW3x4NgmqKXdBiueMBbNLL+GkklqF3Ywvjgr4BR46WfQ9DkboMkJnehrdbx0k
 AeIn6gmgKPTHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E8CF3557EC;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:34 +0100
Subject: [PATCH v3 16/19] expo: Take the display rotation into account when
 drawing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-16-c48543035f45@protonmail.com>
References: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
In-Reply-To: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=3913;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=5fyvcOlpRek5CDpzTrZwHHospegSbmKhp3TucW6/FQU=;
 b=/ap3l8VLFxeQCyQiHWfdVDTM9LlnwhgfRkpt1jTU4hSnxlt+vNxDUrEK7WmhLbPTVcJJMuEQd
 UU9u+EvdrfzALIQD9arYvvuX6rleM+fpJHu2Sk5r/BoXsuYfS1AI05E
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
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

From: Petr Hodina <petr.hodina@protonmail.com>

Text drawn through the console is rotated by the console driver so on a
display which is mounted sideways (a landscape panel used as a
portrait) screen with 'rot' set renders text the right way.

The boxes and the highlight bars of a scene are drawn straight into
the frame buffer though so they stay unrotated.

Convert these rectangles to frame-buffer coordinates in the same way as
the console does it.

Images are not rotated as the bitmap code does not support it.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 boot/scene.c | 65 ++++++++++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 59 insertions(+), 6 deletions(-)

diff --git a/boot/scene.c b/boot/scene.c
index 08ba57ffd6a..9bc690e1423 100644
--- a/boot/scene.c
+++ b/boot/scene.c
@@ -504,6 +504,53 @@ int scene_obj_get_hw(struct scene *scn, uint id, int *widthp)
 	return 0;
 }
 
+static void scene_rot_rect(const struct video_priv *priv, int *x0, int *y0,
+			   int *x1, int *y1)
+{
+	const int w = priv->xsize;
+	const int h = priv->ysize;
+	const int cx0 = *x0, cy0 = *y0, cx1 = *x1, cy1 = *y1;
+
+	switch (priv->rot % 4) {
+	case 1:
+		*x0 = w - cy1;
+		*x1 = w - cy0;
+		*y0 = cx0;
+		*y1 = cx1;
+		break;
+	case 2:
+		*x0 = w - cx1;
+		*x1 = w - cx0;
+		*y0 = h - cy1;
+		*y1 = h - cy0;
+		break;
+	case 3:
+		*x0 = cy0;
+		*x1 = cy1;
+		*y0 = h - cx1;
+		*y1 = h - cx0;
+		break;
+	}
+}
+
+/** scene_fill_part() - video_fill_part() for console coordinates */
+static int scene_fill_part(struct udevice *dev, int x0, int y0, int x1, int y1,
+			   u32 colour)
+{
+	scene_rot_rect(dev_get_uclass_priv(dev), &x0, &y0, &x1, &y1);
+
+	return video_fill_part(dev, x0, y0, x1, y1, colour);
+}
+
+/** scene_draw_box() - video_draw_box() for console coordinates */
+static int scene_draw_box(struct udevice *dev, int x0, int y0, int x1, int y1,
+			  int width, u32 colour)
+{
+	scene_rot_rect(dev_get_uclass_priv(dev), &x0, &y0, &x1, &y1);
+
+	return video_draw_box(dev, x0, y0, x1, y1, width, colour);
+}
+
 /**
  * scene_render_background() - Render the background for an object
  *
@@ -544,12 +591,12 @@ static void scene_render_background(struct scene_obj *obj, bool box_only,
 		return;
 
 	vidconsole_push_colour(cons, fore, back, &old);
-	video_fill_part(dev, sel->x0 - inset, sel->y0 - inset,
+	scene_fill_part(dev, sel->x0 - inset, sel->y0 - inset,
 			sel->x1 + inset, sel->y1 + inset,
 			vid_priv->colour_fg);
 	vidconsole_pop_colour(cons, &old);
 	if (box_only) {
-		video_fill_part(dev, sel->x0, sel->y0, sel->x1, sel->y1,
+		scene_fill_part(dev, sel->x0, sel->y0, sel->x1, sel->y1,
 				vid_priv->colour_bg);
 	}
 }
@@ -604,7 +651,7 @@ static int scene_txt_render(struct expo *exp, struct udevice *dev,
 			vid_priv->colour_bg = video_rgb_to_colour(vid_priv,
 								  exp->hl_bg_rgb);
 		}
-		video_fill_part(dev, x - inset, y,
+		scene_fill_part(dev, x - inset, y,
 				obj->bbox.x1, obj->bbox.y1,
 				vid_priv->colour_bg);
 	} else if (gen->colour_type != SCENECOL_NONE) {
@@ -736,7 +783,7 @@ static int scene_obj_render(struct scene_obj *obj, bool text_mode)
 
 		if (box->has_rgb)
 			colour = video_rgb_to_colour(vid_priv, box->rgb);
-		video_draw_box(dev, obj->bbox.x0, obj->bbox.y0, obj->bbox.x1,
+		scene_draw_box(dev, obj->bbox.x0, obj->bbox.y0, obj->bbox.x1,
 			       obj->bbox.y1, box->width, colour);
 		break;
 	}
@@ -809,8 +856,14 @@ int scene_arrange(struct scene *scn)
 	if (dev) {
 		struct video_priv *priv = dev_get_uclass_priv(dev);
 
-		xsize = priv->xsize;
-		ysize = priv->ysize;
+		/* the layout is in the coordinates of the rotated console */
+		if (priv->rot % 2) {
+			xsize = priv->ysize;
+			ysize = priv->xsize;
+		} else {
+			xsize = priv->xsize;
+			ysize = priv->ysize;
+		}
 	}
 
 	ret = scene_calc_arrange(scn, &arr);

-- 
2.56.1


