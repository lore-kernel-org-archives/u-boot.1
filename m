Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB1B606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L7Jm8Ni+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LiycrDq1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7E92821AC;
	Sat, 19 Dec 2026 14:10:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jHqzLO2F3Rt7; Sat, 19 Dec 2026 14:10:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 332F782288
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689447;
	b=GDp9EGsxbQwwLEopYDYV0RCWEq6/gqfB2h8Bb+O8uCGvj3GeDHtueMSNajtMoEOKx00N
	 mqYBSea1e9OpBUUNWHfhy44JhXS9K6Mf42IWcqsjTYcxX/Li+6wUSPqI8ZLZzS2GjwsMB
	 9q7o3CJuzEKd29PuVUsRiXkCOjKRtsfkNeMS+uhUig8eRcyvU3bmtmngrRj99k8tz4FH4
	 PXmQtXM7ioWf5V3l3x/CyCi3JAzAW6j13Af0MLr7XKPXnInqdy5BQlelwqbcrfkMoS5WW
	 7S43bzOlrDz8Kf6RbEvfb5dscVSdeyj4pVVBC0zyniOWS5Db+zQBxLNXvDOIS6yEG8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689447;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=746CH5OJAZCCFuzDyfQ7tmgaWbY3cKTyVFGDdW5S2N0=;
	b=iOjNGWJXRzQl1SGZZ3CmQa+tgDf0L1OFfkgqB0vrISiICm+GiFKK8VnUP5YVD1Zu7Jhl
	 o0UzpkbZPeeo3poDTud6Vvr2Z7dUuEKaJBLIK+rNlpK32P7MzknY2zH0u3Koa2776+2Dh
	 G2skBp7zk3oyfqWvDySm1A7kSneLFbZtDfn6Pzt9e8RaJlodzY+MA/t3o4thWgyUr/mtF
	 Kz4z+DoqJ2YNGKCcIJJ/YP3/cMfO5VcOKqnAaD8uO5DrRnTO3/XZU7R1/EYLzTAPgO/QH
	 Ymil6BwOsbeukiPLcf37MixAccjS3dJB6ylOvGCLpgFeLF/0NX9fGw7yZhm8xdrcAXg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689447;
	bh=746CH5OJAZCCFuzDyfQ7tmgaWbY3cKTyVFGDdW5S2N0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=L7Jm8Ni+XPpOUyD6T5FchHyK3k38ew7nfTYrQYxwsz4Nkb1aioI7xHZAIT22mJTAg
	 i5m+z6tElxaaNr5tzsjhJzJ6mQ4QI/5UUw0AbqhQRdn6j5HiJyMp5ALWyFbgbFEVhA
	 dv71O/g6SypAgmQJ7dZkoZ+mcfNh2OJ35v7XmpK2SHmzy+x88towQZASE5Yp98CA1/
	 lrrheWqF6CrCyG70OZ5n7KIBFT3J7SnIxaHZbpSZucHjJObVnhGO7lqfaHDT0NEC9R
	 6ii79mYq77+VQBdrzaWLhiXp+w8xt7Euh13/y6E1TzENclb2f6VqQy05juQvIbU+/U
	 jr588RsN0+06A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 332F782288;
	Sat, 19 Dec 2026 14:10:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DA352C6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D7BD040D3C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lEoxVeS8E9iw for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4104540D05
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=LiycrDq1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4104540D05
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B10144333C;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0B7311F000E4;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674370;
 bh=746CH5OJAZCCFuzDyfQ7tmgaWbY3cKTyVFGDdW5S2N0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=LiycrDq1MpXvcpAntHOSxRKWOXJLcSaRWdDmCgM3WdbYTMXdNSSR2m9oPXA5GntKG
 fjszzh/S6Qa9XyXVkDEfgAC/gQ4pqf8jDt5t0fDqGVMHqCSTAeJAfK8kyPLH+vBET8
 4Cq2cdGy7ddyKA+R1Kf3ZT17siWzWm3MTHTkEIMbSCzT0kXvh5oqODcsaFwuV44mUY
 Sv5Nyj4oSoVDYNjsr9SfM80r2Gy/+I1iSDhxNS382kO0cqD4Ti90Kh2zuHchiHFm/N
 kTV8hcd7iHPcH3w0lmDadntM3Rx6ycNHhMpM4JCsupeTAX79+lU6PM4W6JUribLDv7
 +lssbMMQfhYkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 90482557DA;
 Sat, 19 Dec 2026 09:59:29 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:28 +0100
Subject: [PATCH v3 10/19] expo: Allow a box to have its own colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-10-c48543035f45@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=2658;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=h9u1ECiP2Kwzw4IgAPTKZ3K+R8noIIaBdXOrVLdyl5w=;
 b=mXlYOlP+GLVQRwjiDKLgmckDpXL+Fl90LXT0C+TvRtYyUCzKZMYmhrwD2zswXgnHXVIGYydIB
 F0OYqvu8+vZA2by0/z9JA6Jy65girKQ+JBta+dmP7t0g1KIcZ4u8bgW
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

Add scene_box_set_rgb() to draw a box in a chosen colour instead of the
console foreground.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 boot/scene.c   | 18 +++++++++++++++++-
 include/expo.h | 17 +++++++++++++++++
 2 files changed, 34 insertions(+), 1 deletion(-)

diff --git a/boot/scene.c b/boot/scene.c
index 5f7c3eae77e..18ecd02bfea 100644
--- a/boot/scene.c
+++ b/boot/scene.c
@@ -231,6 +231,19 @@ int scene_box(struct scene *scn, const char *name, uint id, uint width,
 	return box->obj.id;
 }
 
+int scene_box_set_rgb(struct scene *scn, uint id, u32 rgb)
+{
+	struct scene_obj_box *box;
+
+	box = scene_obj_find(scn, id, SCENEOBJT_BOX);
+	if (!box)
+		return log_msg_ret("find", -ENOENT);
+	box->has_rgb = true;
+	box->rgb = rgb;
+
+	return 0;
+}
+
 int scene_txt_set_font(struct scene *scn, uint id, const char *font_name,
 		       uint font_size)
 {
@@ -713,9 +726,12 @@ static int scene_obj_render(struct scene_obj *obj, bool text_mode)
 		break;
 	case SCENEOBJT_BOX: {
 		struct scene_obj_box *box = (struct scene_obj_box *)obj;
+		u32 colour = vid_priv->colour_fg;
 
+		if (box->has_rgb)
+			colour = video_rgb_to_colour(vid_priv, box->rgb);
 		video_draw_box(dev, obj->bbox.x0, obj->bbox.y0, obj->bbox.x1,
-			       obj->bbox.y1, box->width, vid_priv->colour_fg);
+			       obj->bbox.y1, box->width, colour);
 		break;
 	}
 	case SCENEOBJT_TEXTEDIT: {
diff --git a/include/expo.h b/include/expo.h
index da156c54ce9..fc1a1c97849 100644
--- a/include/expo.h
+++ b/include/expo.h
@@ -490,10 +490,14 @@ struct scene_obj_textline {
  *
  * @obj: Basic object information
  * @width: Line-width in pixels
+ * @has_rgb: true to draw in @rgb instead of the default foreground colour
+ * @rgb: Colour to draw in as 0xRRGGBB used if @has_rgb
  */
 struct scene_obj_box {
 	struct scene_obj obj;
 	uint width;
+	bool has_rgb;
+	u32 rgb;
 };
 
 /**
@@ -788,6 +792,19 @@ int scene_textline(struct scene *scn, const char *name, uint id, uint max_chars,
 int scene_box(struct scene *scn, const char *name, uint id, uint width,
 	      struct scene_obj_box **boxp);
 
+/**
+ * scene_box_set_rgb() - Set the colour of a box
+ *
+ * A box with a bounding box no taller than its line-width is a solid line, so
+ * this can be used to draw a horizontal rule.
+ *
+ * @scn: Scene to update
+ * @id: ID of box object to update
+ * @rgb: Colour to draw the box in as 0xRRGGBB
+ * Return: 0 if OK, -ENOENT if @id is not a box
+ */
+int scene_box_set_rgb(struct scene *scn, uint id, u32 rgb);
+
 /**
  *  scene_texted() - create a text editor
  *

-- 
2.56.1


