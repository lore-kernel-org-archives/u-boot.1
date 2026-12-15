Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0183606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bP3SU/e0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eras2ZaO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6FE7681488;
	Tue, 15 Dec 2026 13:20:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O0w4JvVMKdRM; Tue, 15 Dec 2026 13:20:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 12C74812AE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340813;
	b=ASYaX8vnyD3uL/hHq/HCYf1YUhzmOPNf7iNtwAk84+mZZjfLAOpbngeR/AtR1rds2SDc
	 u8M0kNitPlqdtySCgoAul2oEVbZhjln+8bQtJF4xHG+l9zzOoYsiDoUulwSE77gAGIFgm
	 2iwL1NZZDK8kB/25CHKMchUsMAVNuw20w8ZH7nk08iVAd5kfq9Gu5BCRPIzJXV5ernBf4
	 FRDoa0D/CPhrJhVvbFOw2gz7ir7d1rfBodArOv03TSEx50q3EALUER+OgVxjt46lIPhMw
	 W99g1XcgZImF+A5rrcnQX2hMF1EHHNFl+r2TLOV4zVSs8ZTmvDbW2yPRqMyZ0WK1SpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340813;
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
	b=QPjfa85TPKlDBbfomCGZkZNRHUlB+o3blkxHh2oZJ2Q7lP6jAMrBFwG/kKh23KRHz+vR
	 uUbywnK/aCKBliSuGsA3K8bbG/dMgkF9KNT4MJjl5/SENQeP9JdMrgKPy6I5h9jLRuoTI
	 7qgMFpIQnaZuFt4q5ThK6LkRRuwvqoBN5OQS4hNMQZAaQXHEHBvmeMa0XJpCWBvd4GflE
	 m2CgTGk3jbHRo3si30NlZfjzpx8ixmidGjaeGQQdfBAdkHPgXgk+jCuU/a6w8qsfBM/lH
	 WWOV/a0gknvjD2EtWwzZFcWEV4BG7u6VxoYHldnk61DUaJ3mmdaywlBouzLaxWFYnIg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eras2ZaO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340813;
	bh=746CH5OJAZCCFuzDyfQ7tmgaWbY3cKTyVFGDdW5S2N0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=bP3SU/e0+m9EU93tZGNIKBfmeyT22chFB6moBqwoPFn19z+vRbcVfkAAdlJiR923K
	 BAypfzR4Zv/lmAkEX+FHJLugeC79VMkI7NQj1DQ/Xr0aVN7Q+YUvb5P02KuF+GxF5o
	 c8XK8EspyxIhErUtHe+GKxx6tkiNRwlQ0t1cZhWcH8sjw9A7cO7F0f58FeW3uKHnqO
	 0dXqG1GtkgshLMr342bGxJxZ8E/D5QehoQsQw+RVo7JJmne8NI8MJOmiEbGbBQvnzS
	 HcnbQXem+2wK3BL/OJY2/wF0r0ktEdL69SqYeONGP3bglNalkbyRPiONkdDzUge2f3
	 qFj1QLhNS0T2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 12C74812AE;
	Tue, 15 Dec 2026 13:20:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 56829105
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 544BF80ADE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wkYHc4V-biuY for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9AA4880BE6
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
 header.a=rsa-sha256 header.s=k20260515 header.b=eras2ZaO
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9AA4880BE6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 68D246243A;
 Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E9B3B1F01568;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340626;
 bh=746CH5OJAZCCFuzDyfQ7tmgaWbY3cKTyVFGDdW5S2N0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=eras2ZaOSvCAZMsFEcgVZIQsjkrN7oxkkGB7gDd+gWZEB9EOcJoD3f7S6z4mfoSOx
 IgIUYJlIwKoie9MsJURlOKIglAlv3Hdfmea/L1LLepB1HxFqrmwULfzCAIwrbMYFhr
 lkiwFognxZkYV9pX8f16iRlke4Oe5p4SbTTjZwt2I5WWOyXYWnQ+pz2IZmrjnrUTTs
 GcTs0k2Bm0DoW3jLYS4XDtBJXYtWiW6hNS109pJJTH8szpG/tQg5b+tLnYWR7PU4fg
 v6Vffm8688ZX29qVTqAodV3bYwN4OtSeJEcI3XQyeHYC4J5xeifrUCFF7/H2qQ+k6J
 +d5bMN9Eodtlw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 731435418A;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:33 +0100
Subject: [PATCH v2 10/18] expo: Allow a box to have its own colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-10-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=2658;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=h9u1ECiP2Kwzw4IgAPTKZ3K+R8noIIaBdXOrVLdyl5w=;
 b=Y5QJf8A9yLdFUeaCLUdEpVuPkmk+CpENby/LRYDsNbLfFhM8/kT7tCX/p2/9gOvCqiyadxoXG
 ED6/uSUmSXXCLPTQZxpKMur4XeZZ3Jf2pQBFwUv9U0VRLhO0IULp2x2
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


