Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124BF606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WPfrPx14;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuNSKtWp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E2A6841011;
	Sat, 19 Dec 2026 14:11:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JRBrx7lTp4Wa; Sat, 19 Dec 2026 14:11:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2C19140D54
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689463;
	b=eSgJ0YmTwgQfPte8H5Q4hNaGQkxHO9ocMWautxddpVaFv0buYgMUMUZNgVPf3Oz1aZgV
	 ZrlC6bsA9NExXAxME6n9nrojaQ33k4ellFadRBtdg9Z5ie+z8uolZgHj4nPa1IsHF6VRX
	 yvQvo1FOnwhzG4ZYrBMp64SPz2oXEwVldFtfyolbwNvw6H1oS2wwncNYVSIXuI+GP2B8U
	 2S9ymc3l0x6N434xiPHC9O2wMUSGoid3TdQzFYS67aHxXdmWPLNyyEjtgOw0L8JU/4OJY
	 jnjEtBXKOzW56/I/4Yb1RSlHeg78lkvh5q902wd8jp1yozB1KYX0mxipaZRvjIzDatQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689463;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=zWYmH7I3omHK6vflNpu7PQQx9gjRXEiHlwXdYaMmIGk=;
	b=av+kBDT4KrhLzsfBSajsacIYNfWkw3pulFbpGIfhx7BqdHVGKKSTLHjO65B8xL2q/Yfl
	 k3fv1NOxhj21xxOsbZf+b0ThlEPq39Bsld6RwqE5qJapUKBeRbBlrqjxd26htQLwaWKNo
	 ioaZ1JfOi3tQuE6OkmgUY4y0AM7sSymvW5dfiHco3c4ilk0T5kgf3U/lp97p9Bzs9Pbzt
	 YFuGBAM10U5qFswwn05lFL1T0Cq7JbX2xlPYnKfFCTFb56VnNhb5+11Ls9cGleki4RkLj
	 xcNZcRctuJAiTeGGFMMbvBRWxgZ2R9hxV37PyA2ElNT23BqeWxc5UitOHFKRREGg+Fg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689463;
	bh=zWYmH7I3omHK6vflNpu7PQQx9gjRXEiHlwXdYaMmIGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=WPfrPx14NkSCxRdVFAZIUXt13wr9+/OALjdO9NMW5yVEE33sd9YGBZKCvBF6UbWCj
	 UmRmIdCKjtjoT+RURv2ZhOiYzBrx7C2OxmMsGAmk5VL1KlACtloOtJ4DPJZwAvAgFY
	 G4klA5N7Ksw/oiN2mQdZbaYSBwAkh4eaRPRbX+Efh6/ZIqz/Q1WBSw9cuAKoQmBsUP
	 l3pX6VD4Z9VlTWZKs4XMRl2JXjEWTSxNjAL7xJiPVyZJnAnmbKI/gXrniWmicCkLIP
	 yhj2H31hNYu+yHgyAodF/vSXU9k4Ch0uB2CaJnxlPyFRtTkeXihVnmoz6kDBDvuQZi
	 Gx3E96r9CI+EQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C19140D54;
	Sat, 19 Dec 2026 14:11:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 141E83499
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 05AD540087
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fzx50HX_q_9T for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4E22D40063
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
 header.a=rsa-sha256 header.s=k20260515 header.b=kuNSKtWp
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4E22D40063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 46C4E618BB;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 75FF91F000DC;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674370;
 bh=zWYmH7I3omHK6vflNpu7PQQx9gjRXEiHlwXdYaMmIGk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=kuNSKtWpCUchwDsRSWO9yC/nnKEVneIHHt0vhMe7mRmAice4/Ej5QnhAAdqe7WG3S
 agriOpUcx49KK+IxMNOokBnx//yT/wZUpOFlwx469//wxgj5Sm0tYUR2AsY7ug7e33
 he+sOvZR654zctuSyXBZiy353vG5Bd822vNqe5on8n4AMHdVXHBhF85cMHjNFJgMR7
 gPrpGIwMk+s3ZyWdPga03ZjlWEiLlC6kGtu9aflARtWEei2X8EDGsNcEnxa73oub/a
 pULF5WwXruVFZNTyj89to5O+RS0C0ijSPChOvlhARVVQDT3ZNgk/Bl2I9LOkZvpoBx
 75CWhlZ6b0P8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 07ED0557E1;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:30 +0100
Subject: [PATCH v3 12/19] expo: Allow the highlight colours to be set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-12-c48543035f45@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=3196;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=u/pacKxcmUL1PlFhrmQG+szUgXABeW/qaFUZp6cKWMU=;
 b=7wn927/kqLAtNQ+6WQ96FvG1QN6BqGj9HCTIvbQFu3tO6IvdEfIwEzPUkm1t29/kefh8fH+8s
 C4MJbN0cijKCCJqJZa/y35NK3auj1oPeiWe3UAaR6GjuLXh2pqBK7PD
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

The selected menu item is drawn in reverse video. Add
expo_set_highlight_rgb() to choose the colour of the highlight bar and of
the text on it instead.

The video device's colours are put back after each item is drawn.

Also add a small helper to convert 0xRRGGBB to a display colour and use it
for boxes as well.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 boot/expo.c    |  7 +++++++
 boot/scene.c   |  6 ++++++
 include/expo.h | 18 ++++++++++++++++++
 3 files changed, 31 insertions(+)

diff --git a/boot/expo.c b/boot/expo.c
index 94413acd381..c260b219d20 100644
--- a/boot/expo.c
+++ b/boot/expo.c
@@ -241,6 +241,13 @@ int expo_render(struct expo *exp)
 	return scn ? 0 : -ECHILD;
 }
 
+void expo_set_highlight_rgb(struct expo *exp, u32 bg_rgb, u32 fg_rgb)
+{
+	exp->has_hl_rgb = true;
+	exp->hl_bg_rgb = bg_rgb;
+	exp->hl_fg_rgb = fg_rgb;
+}
+
 int expo_send_key(struct expo *exp, int key)
 {
 	struct scene *scn = NULL;
diff --git a/boot/scene.c b/boot/scene.c
index 18ecd02bfea..08ba57ffd6a 100644
--- a/boot/scene.c
+++ b/boot/scene.c
@@ -598,6 +598,12 @@ static int scene_txt_render(struct expo *exp, struct udevice *dev,
 
 		inset = exp->popup ? menu_inset : 0;
 		vidconsole_push_colour(cons, fore, back, &old);
+		if (exp->has_hl_rgb) {
+			vid_priv->colour_fg = video_rgb_to_colour(vid_priv,
+								  exp->hl_fg_rgb);
+			vid_priv->colour_bg = video_rgb_to_colour(vid_priv,
+								  exp->hl_bg_rgb);
+		}
 		video_fill_part(dev, x - inset, y,
 				obj->bbox.x1, obj->bbox.y1,
 				vid_priv->colour_bg);
diff --git a/include/expo.h b/include/expo.h
index fc1a1c97849..d38b31b3094 100644
--- a/include/expo.h
+++ b/include/expo.h
@@ -108,6 +108,9 @@ struct expo_theme {
  * @text_mode: true to use text mode for the menu (no vidconsole)
  * @popup: true to use popup menus, instead of showing all items
  * @show_highlight: show a highlight bar on the selected menu item
+ * @has_hl_rgb: true to use @hl_bg_rgb and @hl_fg_rgb for the highlight bar
+ * @hl_bg_rgb: Colour of the highlight bar as 0xRRGGBB
+ * @hl_fg_rgb: Colour of the text on the highlight bar as 0xRRGGBB
  * @priv: Private data for the controller
  * @done: Indicates that a cedit session is complete and the user has quit
  * @save: Indicates that cedit data should be saved, rather than discarded
@@ -126,6 +129,9 @@ struct expo {
 	bool text_mode;
 	bool popup;
 	bool show_highlight;
+	bool has_hl_rgb;
+	u32 hl_bg_rgb;
+	u32 hl_fg_rgb;
 	void *priv;
 	bool done;
 	bool save;
@@ -653,6 +659,18 @@ int expo_render(struct expo *exp);
  */
 void expo_set_text_mode(struct expo *exp, bool text_mode);
 
+/**
+ * expo_set_highlight_rgb() - Set the colours of the highlight bar
+ *
+ * By default the selected menu item is shown in reverse video. This selects
+ * the colours to use instead, while a menu item is selected.
+ *
+ * @exp: Expo to update
+ * @bg_rgb: Colour of the bar as 0xRRGGBB
+ * @fg_rgb: Colour of the text on the bar as 0xRRGGBB
+ */
+void expo_set_highlight_rgb(struct expo *exp, u32 bg_rgb, u32 fg_rgb);
+
 /**
  * scene_new() - create a new scene in a expo
  *

-- 
2.56.1


