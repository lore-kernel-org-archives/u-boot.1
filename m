Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDC4606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VV6I83X9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WB/HDPMs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB50F608E9;
	Tue, 15 Dec 2026 13:19:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GVPPp_FGK6B7; Tue, 15 Dec 2026 13:19:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 377A260BAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340798;
	b=ZKVVfg7gW/g/E6tjpdb0I8kfDQi5hWQqTUjAQodK5AOjbW1SQlu0U2qrgg1Ow7ijihEW
	 FuHoLV9ZXQSSIDxjz+YNEmxAMGkmQ4hD8PsrDb7zyBsZ59975vw8Nz3ltEdcwPo1E+tbv
	 TRHTjBDNzAELviK4y88/nQjz5rX3k2RBcbm41CGuytpW19aN5fsgLYpmZqb8qMK0u/p/b
	 o6bK/n3YB5dAHKNCkAKk07fTSYQb9GVAseK1g9xLreH0/uduObyDynD1X9/KrCtlfJT+Y
	 LdRwiKehgk/TSznsKRWI+9846mOSMQI49QvLQuGf1Wz5RIQ7ff5tOEGKeAI7evAXlvQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340798;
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
	b=kQuRHy3cdtkA2gKq/OeDoRlr5gNTUdcuscu99xdtecYAIBQzR1YOLe2vHDNJ+rRqoJ9l
	 a8bAGDnXB+/ie305n4FPMzulUTCuJVbFFsojcPGo3wLPGuxNFcdp4dMn/c0RQg7NvrnP+
	 /rx363r8FPXRhR9b4yMn48M4Y6FMUqwy2kmoF1mXrmv7E1YB5QuM6+ZV1hFHoh3FWKsbK
	 74e3yjx1h/jrNUXB+lxa5G+UA3MA1emfgvjSkyiyZUAXYqb66bstZzLi5eXsJKM0rMyN8
	 OIIDq1sIxfghU2akxsRqB49Xo33ba/h9nILqmt5kDBQ4bXvUVmoTWERfTWGr7lall7A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340798;
	bh=32BHpHc21wmWyUqELuynOI8otXwaFBmQpStfwuSb2KU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=VV6I83X9H/f2PXds6Ic488DTvXZeLfNP1+eKq/Jddi0mktCZCx8UuXCmo7whUx5nH
	 8hEWDLZqOm1l+ZbuTizxG5Awn6bm7zCszGaGhTuODExt/VC0iAhuCHYCoTurCzZgnf
	 5PHgoXFEpvbSjqeuodx7+mk5jut7/rBTzKgKP95YrcSmtGvSCJkg0Hn1aDoMMZ04fH
	 GABVd3QFTNF3eW64dHiOX0b3Ih7rlqxnqoR8C/Gh4xd9KE+Ya1XHNcXq1YW5P21+A5
	 0ivbjGeKL8RSWyjZWUoYvuM2k+COI1rFENtOYg5HWAfy0tmlq/vIW8zOvpdUpq3S0w
	 qRb6bCHU2UrSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 377A260BAA;
	Tue, 15 Dec 2026 13:19:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AD97A1A6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9F5FA40AD6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tfvdTXqAEHMp for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D44D540ACA
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=WB/HDPMs
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D44D540ACA
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 502394535D;
 Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B2D761F0156A;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340625;
 bh=32BHpHc21wmWyUqELuynOI8otXwaFBmQpStfwuSb2KU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=WB/HDPMsafVEVSxtvsh9nbS+7DVaIsCbYbL53F4rhMWmb40yArl1vtIIwjLK/d2yY
 jS92cZnl1G4Ax6p3jrScFJMsgU0d3K4YA/N4Oodi1DAG/1NInBDcuGW66IDZjCRp15
 zWCiiYfc/TQVTMvVQvFeo8fddt7FQCZ7mg3i6te1UBCFqCkBmavCfw4S7R+HHkRdrs
 boOXvgwr5mYdwJxIpf4pYN/xKMiUKGmQ5XEPe/DvGegD7mjL+W8o7evMzWGZQoTa6L
 Ik3ybPoeeIJ3X+jfQm5Xin2psGL0QxfOLx5m1O9COXbLvhkDVWhj2ecqCQheEtFPTY
 /eh1lK0+FCD+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4478654197;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:37 +0100
Subject: [PATCH v2 14/18] expo: Allow the background colour to be set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-14-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=3847;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=E+YpB4x48DnzEQ2+N9EVupgkSbI4hAthe3Muk2u/IQI=;
 b=xpy/VOVt/HpyULzKuBQ5CopCwhwM7d3t/YH29gVguSosA9ncL2q/LPS1upyAIffwLjJVDpQHF
 sK3ZzNREaXxBgYOhCQcruhs/VtuzdDl/w2HSEJR+N9W2pOSM5s9T4UH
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


