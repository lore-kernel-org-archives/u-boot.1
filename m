Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6428D606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rghZYPsP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7kxt4QP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 400E08231A;
	Sat, 19 Dec 2026 14:11:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vzJ0wAh31thy; Sat, 19 Dec 2026 14:11:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8284882317
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689461;
	b=gg9SD1Q0ttjkITb+jILD/gqLu1Yowy9a9vyVGo/aSGnLFZEoMt3oK1QByUxKZ5k90N8p
	 60SP6OMIZdnx5ProAZFDHsvVAaWrMWAwhu8hk7FKnhVCwZcKr1t9esP4spuzlikRngKmc
	 mWHfVoLxxuoymlpdZclA+i6TiyW+OJ46b1bHfFfEKT1ii+ADsGP8+7lIdou5yTtLHGZHl
	 0d02DMp49XU5b5p5jaIGDbAvtnmNeu5FFDDgmqqLRX91dR/rK33/hLJ/9+bPPuRjtV1h9
	 RPMSxI1i2Q/EnvKEr+dkZSBLFKt+boWgo46Tbg4RextR1cT15f4Z1Rm5FM8HRbVyofg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689461;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=32BHpHc21wmWyUqELuynOI8otXwaFBmQpStfwuSb2KU=;
	b=FYjBrjdZdwExZj/MDMUY+E0Lo6CMtzJBIt/ur08U2VgYYlw5kVXdbDTJvVu0bs4XgWT5
	 pWnYbJObmLSX6NAIdyGWBPFhTzO6rXdnUyM/DyN7l2sUoRg1PJI4xCPQC8rXJX3Z7RB6H
	 HMlWVNhw90wXra5+AWP8lZ9zkhZ8qKX4ZP7QFhR4tGlkojgJq2j3PDWBo+E0zAFomnYFO
	 8QvWCYq5uAKIJUSEeGA0PQK8v3/LGHmfaTrRwlOTMUV0mIk9+O8ck209+oaKaAllrMVV6
	 4Si1KSiANQFQycUV9ohcJWNxpCdNVGLlAJ012hzCGSFnH5z/oVQzTpaoPW9/mU1Q/Jg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689461;
	bh=32BHpHc21wmWyUqELuynOI8otXwaFBmQpStfwuSb2KU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=rghZYPsPy70drhHFLS1M+SuyArRUpAtjVPb4Uf3azeaRaHRqnpMZTh2p9kmBwpXd/
	 vDOVUiV1KAnJXGzCeDLHYiH2wp66A0Os+8WrJAhG8KSE+bo6OShDCuwJo5GuPYLM/2
	 1Kg22pTznFLA2hHF2xJXi8i00C9xyx0tpLv9yFCeMXeK7YLUkGbbAXj/9Fa5/twxdt
	 sT2Y0n9iFN9CKUVmxeFMefPr7K6JX8mS1TJZPbioSw6VLpLiJtmSxJpyLDdGEujx5i
	 b6OvklT6ZgzvQ1JK6RWrWunUTDE4S5IJQeaKctM+dxGTxaQpL9Vd/0yoReoiwZRLfZ
	 5h6JA48gYIn8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8284882317;
	Sat, 19 Dec 2026 14:11:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F1404E4E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D809F6067A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5RXWryldFvM0 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 12D2D60679
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Z7kxt4QP
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 12D2D60679
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D08C0618CA;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E722A1F000DA;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674371;
 bh=32BHpHc21wmWyUqELuynOI8otXwaFBmQpStfwuSb2KU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Z7kxt4QPHt1yG1WohIlvo/X24VrEmzh76E0KYr0iyJa3zLU0TTShPRWnsKv53/Bos
 2+P8mQx9pXZ7XcziCah8Q7oiyNCex4ZcVUpMV8PjN7+bQk01j9OXHGTBUGVF9ls+ej
 j55N5yr1P56mOLFfG2bUksd80WOxqOQrVe+YWmvyQ1udY0vOOzJgCB5zmFePdf5h9a
 un9PPGG4m3x9Z7H+ZOZAJXOHHufMzaYQ0lOprrbIZ+3yPw1QESRzBywtA3Plbj30xu
 wMdPz6PESBzS88UPU5YVbkM8HJ8ZpYsjfStmY4hBTTuZI8WbGtSfLsI/Qs/vwR+Pzn
 0HxPzR7xorvbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 79A68557E7;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:32 +0100
Subject: [PATCH v3 14/19] expo: Allow the background colour to be set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-14-c48543035f45@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=3847;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=E+YpB4x48DnzEQ2+N9EVupgkSbI4hAthe3Muk2u/IQI=;
 b=IsepZ/tih+mSG7fgfXXIf5mZzM9h9yYl6B9vfXAda0vY/VgKJ8rqbZ0fHEgDpa1lpOix6UPsA
 phJWCB34abPB9qWeg6heQp8TrqOd7zDzrFQCIKqfqVOWZYBJGPzTs7/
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Expo clears the display to black or white depending on the video
device's white_on_black setting.

Add expo_set_bg_rgb() to use another colour instead. The colour is also set
as the background of text while the expo is rendered.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 boot/expo.c    | 42 +++++++++++++++++++++++++++++++++---------
 include/expo.h | 18 ++++++++++++++++++
 2 files changed, 51 insertions(+), 9 deletions(-)

diff --git a/boot/expo.c b/boot/expo.c
index c260b219d20..77ceef050fa 100644
--- a/boot/expo.c
+++ b/boot/expo.c
@@ -215,30 +215,54 @@ int expo_render(struct expo *exp)
 {
 	struct udevice *dev = exp->display;
 	struct video_priv *vid_priv = dev_get_uclass_priv(dev);
+	const u32 old_bg = vid_priv->colour_bg;
 	struct scene *scn = NULL;
 	enum colour_idx back;
 	u32 colour;
 	int ret;
 
-	back = vid_priv->white_on_black ? VID_BLACK : VID_WHITE;
-	colour = video_index_to_colour(vid_priv, back);
+	if (exp->has_bg_rgb) {
+		colour = video_rgb_to_colour(vid_priv, exp->bg_rgb);
+		/* text is drawn on this colour too, not on black or white */
+		vid_priv->colour_bg = colour;
+	} else {
+		back = vid_priv->white_on_black ? VID_BLACK : VID_WHITE;
+		colour = video_index_to_colour(vid_priv, back);
+	}
 	ret = video_fill(dev, colour);
-	if (ret)
-		return log_msg_ret("fill", ret);
+	if (ret) {
+		ret = log_msg_ret("fill", ret);
+		goto done;
+	}
 
 	if (exp->scene_id) {
 		scn = expo_lookup_scene_id(exp, exp->scene_id);
-		if (!scn)
-			return log_msg_ret("scn", -ENOENT);
+		if (!scn) {
+			ret = log_msg_ret("scn", -ENOENT);
+			goto done;
+		}
 
 		ret = scene_render(scn);
-		if (ret)
-			return log_msg_ret("ren", ret);
+		if (ret) {
+			ret = log_msg_ret("ren", ret);
+			goto done;
+		}
 	}
 
 	video_sync(dev, true);
+	ret = scn ? 0 : -ECHILD;
 
-	return scn ? 0 : -ECHILD;
+done:
+	if (exp->has_bg_rgb)
+		vid_priv->colour_bg = old_bg;
+
+	return ret;
+}
+
+void expo_set_bg_rgb(struct expo *exp, u32 rgb)
+{
+	exp->has_bg_rgb = true;
+	exp->bg_rgb = rgb;
 }
 
 void expo_set_highlight_rgb(struct expo *exp, u32 bg_rgb, u32 fg_rgb)
diff --git a/include/expo.h b/include/expo.h
index d38b31b3094..8830d8d2b24 100644
--- a/include/expo.h
+++ b/include/expo.h
@@ -108,6 +108,8 @@ struct expo_theme {
  * @text_mode: true to use text mode for the menu (no vidconsole)
  * @popup: true to use popup menus, instead of showing all items
  * @show_highlight: show a highlight bar on the selected menu item
+ * @has_bg_rgb: true to use @bg_rgb as the background instead of black or white
+ * @bg_rgb: Background colour as 0xRRGGBB used if @has_bg_rgb
  * @has_hl_rgb: true to use @hl_bg_rgb and @hl_fg_rgb for the highlight bar
  * @hl_bg_rgb: Colour of the highlight bar as 0xRRGGBB
  * @hl_fg_rgb: Colour of the text on the highlight bar as 0xRRGGBB
@@ -129,6 +131,8 @@ struct expo {
 	bool text_mode;
 	bool popup;
 	bool show_highlight;
+	bool has_bg_rgb;
+	u32 bg_rgb;
 	bool has_hl_rgb;
 	u32 hl_bg_rgb;
 	u32 hl_fg_rgb;
@@ -659,6 +663,20 @@ int expo_render(struct expo *exp);
  */
 void expo_set_text_mode(struct expo *exp, bool text_mode);
 
+/**
+ * expo_set_bg_rgb() - Set the background colour of the expo
+ *
+ * By default the display is cleared to black or white depending on the video
+ * device's white_on_black setting. This selects another colour instead, which
+ * is also used as the background of text while the expo is rendered. The
+ * colour stays in effect for the life of the expo, there is no way to go back
+ * to the default.
+ *
+ * @exp: Expo to update
+ * @rgb: Background colour as 0xRRGGBB
+ */
+void expo_set_bg_rgb(struct expo *exp, u32 rgb);
+
 /**
  * expo_set_highlight_rgb() - Set the colours of the highlight bar
  *

-- 
2.56.1


