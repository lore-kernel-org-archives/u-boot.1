Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12329606A326
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=W20r7vvy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6H+1tVM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DDBA060BBF;
	Tue, 15 Dec 2026 13:20:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gRwDuHI_Grjw; Tue, 15 Dec 2026 13:20:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0885760BA1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340804;
	b=g/X4qb8DyDuTIWWQzRSkxo4p1l9L1lVwR+33llYS9RZE+RmDgpUZjyOYmWPpHExCigua
	 SnH+mL1bvYKIYdsbBSK9EpnkQ+GP8tRBXA62Fir5lZOwO3FkUIcHXxdtEsfnxEuHWwG42
	 Dl7IRU8NVSAcDT1gUSVjSFm9KZFseet6R11qTdbdAUZCpYuaK8zEJh2H1WkXVpxoZ7EAN
	 ts59XL0VQNhDGZkcfNzONne43SkqXBNpA0tWabHIaQyYAgNjYSWXXjF4Q+yYNrUZPTJQB
	 pPIY3ynLIAUtNJO8HqC/cda9ukljE0PI+tRFsb//xBkI4zOsRNz7o6+rCfLhihz2nZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340804;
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
	b=sI/PqjJ1hzeEvhlo8HRE7yBYVnSIO7F5b/ez5CSpLi+p132zlniRn02tYDsNHlBLN9aX
	 M/RMv9MJXTxlK6KrBJlMXVHhkYHdiWP9T/O5nJyApK8JGspfCt9Ikh03+qgG3hotRR223
	 VkK1qzNvQJorp6UJtsJQekdsi74qyv7liIiw4IjIMEYQda6oNc+t/OqPMQ7M7QL3Wrptf
	 bYlrRlmjulcjbzljh2HSWt5ojq/PlPONGUCdthhlA/PNvikO+gqI9DFItq13AMrS23Fdv
	 w0+ClG2Z8qjEt0vSNducoApZTr5ObgE7ObvAdcjDoS6HkQZx+zPCqaj3zKu8J4bK2VA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340804;
	bh=MoXOJptM2F+X0lfECYOyE4mxljeujxJQPuataY2JONQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=W20r7vvyAo65cPoqJKfHEvGN0LJc2u0T48ZpHi3cyMCUQN4daxJU4w9iLnqYUDtb4
	 BZeQ3noC0WAwhm/0jhjDsHwOR98+vGASr3r0hyDCTivjVQSX4tE5hh/breVHyetUUY
	 Qm/XbrNBFYmN90A4iE6nNK3gi1vLq18DbOkDCGvjK9PCbqWfQK2DSq/tO8KwWPjlmU
	 OHOoGCy9eDOdYJndXyMd3XAjUmMEUnDwiPs4C16lwgfN63SjwW95sPv9WaGYNGhdcp
	 7t8bbC3dFPLvu1CFpMktIWNiLtIMCIXEZIqf+CrT9UudYb9FU7RO5Xhbo4lH7xLrse
	 DhSIO8fy8vifg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0885760BA1;
	Tue, 15 Dec 2026 13:20:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DDB6372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 235AF80C17
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nJlSNH-z1LiA for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4F3B580BA6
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
 header.a=rsa-sha256 header.s=k20260515 header.b=f6H+1tVM
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4F3B580BA6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2537562437;
 Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2B9431F0156D;
 Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340625;
 bh=MoXOJptM2F+X0lfECYOyE4mxljeujxJQPuataY2JONQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=f6H+1tVMCaqZmcoxN0VndxAn7QOdzAcPmVfchQYmvY5+jTFlhE/7M3bqTbsRcoq+L
 EmM/k9bMHYt3ihD7i1YAP/1k1nwQBDwTeRQj6wOqqxb4BiKKnKAxwWrT/LTXztkwEf
 D9eh2A7SgY1DTJS5U/RhlyP0cLO/kowljnVPgQigRnXZBxKAjkzFG84uEDN0ABPscF
 GwkEOOVTKDgwpwcjayE0e6ltDJ1uc9aVaFF4S8SEz0BFqowOpBgGWIO+Pv0EJOKuDI
 mAH/0vUGLuPr7mqNPvvl3zrcTLBcFhfkYULTBXoEuULLBdwQfzz54PMTg+apflqZ9w
 re/6JMmZ/4oNg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AE1D75419D;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:39 +0100
Subject: [PATCH v2 16/18] expo: Take the display rotation into account when
 drawing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-16-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=3913;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=5fyvcOlpRek5CDpzTrZwHHospegSbmKhp3TucW6/FQU=;
 b=M3WSP3i/3/noSJGv/MejykeoGYac9VIdtEDeHybSVe7/59BIc5NPiFjKPEv2R5gB/Y/qtJOug
 jMCLB+zUwqxAHykgJlExfyJYvtOSGqzKy4bEOrGV9TS51LnbDdVWmM0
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


