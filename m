Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74413606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lrqWfDXq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhklEcER
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 508C380F74;
	Tue, 15 Dec 2026 13:19:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B2oEdsAsDL47; Tue, 15 Dec 2026 13:19:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7EF728108A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340794;
	b=IOeowIOzaMrMcuRBUrNsDJ77Piom3sXQiOgB3520X6KrcXRiq/v0O+fTQK3dXWR0tG3d
	 pBJqOwWKi/LQGEQ+b25Akn/YPgS1uOXwqWe+NCK2lbKZCilgCJ5x8zUL708n9+K2w4vzI
	 2H2WE7xkcrJf4szqjB7eOq3kQX+wIbNj7E39mmRTO94mTs7k5dQtLSsKZEDip6m2BGNn5
	 Nd3+XxTl6f7tjneTPA+8A7+1J0u/Sw/3uaDOqzL7fAU9ERgwkAcoWaSsuftWt2g+Yo4sk
	 PEpeQbLS7Cy4PT5d00R+St+xPVpQVN5K3ELTe1w9xwhuHXpV3LQ0+RdJo7wlaid5UiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340794;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=gsviO5UZ/To0nN1lVYxoMhKnPkt0OT9KtROleNFeG2o=;
	b=SkklgYOPHUfVCV7ZUGDoHET21BCRituy9xdd62wW5bUHRms6i6gaTF7YCo4h9mEylTVK
	 456dKBMyEoUoUJ/6oZrv4w9B0uzRHh3qCazs/Yfj7sxucjpqO0i6aqROLwinqdGqk78Iu
	 Fi9vRXAITry68JckwSIzs/VEUHo5OMwHOsJnjD1W863TcN3cbCHTDAs6Pvaor3XdzDqcW
	 FUHQ+m8PT/BHgCmoRn1IwOjuNK3ui+sU/p7SgLGsg9lhArKoALwbr9U/X9ow09j72qaXZ
	 RgjjkkeZcvdu0tz1swMfVwtRiUYp3S49lja9evhNbOZisJzXGArhHyq2fxh7xNMsvXw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340794;
	bh=gsviO5UZ/To0nN1lVYxoMhKnPkt0OT9KtROleNFeG2o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=lrqWfDXqbpYzS4KKVVzJrP5jOBU8FvBHm1UkINj5BB3B42COSMSiA5lvIKNAbrS0z
	 WtLvJZD+ojzHvdR+cKe682PwIlzIbzefklfXpNXKXR0AFpZd4sLH4RUsWQn8Xj1ogB
	 1h5FMkzMjMUcOXK+5Wx0lDTeI2ybsdqK964PxJeB87vD/LaqT0IgSPQSVdHPIpzQxj
	 k42+uoezMK9WSI9qqM0VyH8ugFZRhP4PPPXBxwLiRiG3ozdx+YBkb3eHiBye5IwbfN
	 B5/e3FXPVULiPyOAAAIuMwVHYYDR++KZODKlCo8P977vbphwhQXkIMJoIWPNkDSKM0
	 w1ZdEDYnWBGEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7EF728108A;
	Tue, 15 Dec 2026 13:19:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4098AF3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 26709405A3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AyBGnEDDwjkQ for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5B85B40384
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
 header.a=rsa-sha256 header.s=k20260515 header.b=YhklEcER
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5B85B40384
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2DDEC62431;
 Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 85E381F01564;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340623;
 bh=gsviO5UZ/To0nN1lVYxoMhKnPkt0OT9KtROleNFeG2o=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=YhklEcERFNwmVPIhDs6KOIKMAt89hwqURzLk2iQR/T0h3hGdO+bjruzT3xKBa6AOq
 U6kFAgA4DCCPeAf37+kpR+a80en6UZF/+Ea3Xj2h+uTEOV2DZ+jQvP4q8J+Oy1BK0t
 D/Nd+rnToJkZ6TKcBlVk95+IkPzsidHi8WUsivXORpS6cJAqaj7FJwwGWcGO5RxCWX
 QcDDnxu/0+ZaxLGNQ8twJUVtZmb9mM3w8PbsJbMtcbxqcWu9aPG48EWIPN5ifBIjXF
 qI2lJNcikZzeub/BzHDMNW1gEZIGutqRESUwB1pat1aq0qILwjYbu0DQR/rb2PzxUi
 IM8Rj5iePbyQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 12A5B54183;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:31 +0100
Subject: [PATCH v2 08/18] expo: Allow a text object to have an RGB colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-8-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=2994;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=eCtbgBb68vckPEj9j5uSHD/r14Qh5ZSZ3y7aFtlsBFw=;
 b=J1XDe0oG0o2eX2hqUmsFsaPpRK3d5Wtq6hQhmSWDuUChvXAZxUGG9W9bL821AHC1k9yAfTVKe
 H7JKS9kQLLjB0/u/gQ1xC1RCk+qj4I79a9bVhmyNEV+Es3TbHZnpxXE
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

scene_txt_set_colour() is limited to the sixteen console colours. Add
scene_txt_set_rgb() to draw a text object in any 0xRRGGBB colour. It
replaces any colour set with scene_txt_set_colour(), so the last call
wins.

Like the console colours it is not used while the object is highlighted.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 boot/scene.c   | 21 ++++++++++++++++++++-
 include/expo.h | 17 +++++++++++++++++
 2 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/boot/scene.c b/boot/scene.c
index 9babd765b9f..5f7c3eae77e 100644
--- a/boot/scene.c
+++ b/boot/scene.c
@@ -258,6 +258,19 @@ int scene_txt_set_colour(struct scene *scn, uint id, enum colour_idx colour)
 	return 0;
 }
 
+int scene_txt_set_rgb(struct scene *scn, uint id, u32 rgb)
+{
+	struct scene_obj_txt *txt;
+
+	txt = scene_obj_find(scn, id, SCENEOBJT_TEXT);
+	if (!txt)
+		return log_msg_ret("find", -ENOENT);
+	txt->gen.colour_type = SCENECOL_RGB;
+	txt->gen.colour = rgb;
+
+	return 0;
+}
+
 int scene_obj_set_pos(struct scene *scn, uint id, int x, int y)
 {
 	struct scene_obj *obj;
@@ -577,7 +590,13 @@ static int scene_txt_render(struct expo *exp, struct udevice *dev,
 				vid_priv->colour_bg);
 	} else if (gen->colour_type != SCENECOL_NONE) {
 		tinted = true;
-		vidconsole_push_colour(cons, gen->colour, back, &old);
+		vidconsole_push_colour(cons, fore, back, &old);
+		if (gen->colour_type == SCENECOL_RGB)
+			vid_priv->colour_fg = video_rgb_to_colour(vid_priv,
+								  gen->colour);
+		else
+			vid_priv->colour_fg = video_index_to_colour(vid_priv,
+								    gen->colour);
 		/* only the foreground is changed */
 		vid_priv->colour_bg = old.colour_bg;
 	}
diff --git a/include/expo.h b/include/expo.h
index 4d5d8b2a4cc..da156c54ce9 100644
--- a/include/expo.h
+++ b/include/expo.h
@@ -352,10 +352,12 @@ struct scene_obj_img {
  *
  * @SCENECOL_NONE: Use the default colour
  * @SCENECOL_INDEX: Use a console colour, enum colour_idx
+ * @SCENECOL_RGB: Use an RGB value as 0xRRGGBB
  */
 enum scene_colour_t {
 	SCENECOL_NONE,
 	SCENECOL_INDEX,
+	SCENECOL_RGB,
 };
 
 /**
@@ -833,6 +835,21 @@ int scene_txted_set_font(struct scene *scn, uint id, const char *font_name,
  */
 int scene_txt_set_colour(struct scene *scn, uint id, enum colour_idx colour);
 
+/**
+ * scene_txt_set_rgb() - Set the foreground colour of a text object to an RGB
+ *
+ * Similar to scene_txt_set_colour() but allows any colour rather than one
+ * of the console colours. It replaces any colour set with
+ * scene_txt_set_colour(). The colour is ignored while the object is
+ * highlighted.
+ *
+ * @scn: Scene to update
+ * @id: ID of text object to update
+ * @rgb: Foreground colour to use as 0xRRGGBB
+ * Return: 0 if OK, -ENOENT if @id is not a text object
+ */
+int scene_txt_set_rgb(struct scene *scn, uint id, u32 rgb);
+
 /**
  * scene_obj_set_pos() - Set the postion of an object
  *

-- 
2.56.1


