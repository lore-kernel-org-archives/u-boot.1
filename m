Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F324606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Mk4gjjpE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCOZlcVJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 25608810B3;
	Tue, 15 Dec 2026 13:19:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vpgmMuPuWbMV; Tue, 15 Dec 2026 13:19:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3B56A810D5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340796;
	b=jNrh9kFs0uUMJldWtgTI5VB5AqdVBAmxqTVceYUSZ3bTBXvxq6UAwyIatxEv2yYsVrdu
	 roVfpYwFnJstSAiAhycNJQM4mgET1mrxEoccVe82MfiSj1rQrPqskRz0I7GRsjvPhVupL
	 mn1zqO1EYLkr7GBM5qv13ImQg7niIh6Z9lnOiOk/dg/LqLGv8F8IEt2m61aDXvJluz/8o
	 khgVAUFW/eGeypRmj2+kj6HJRXQI3maOHbQUlF7Ptyeieiuja1qjgq7A1wzbGal3orkBf
	 QR2AL/xBswCv+oQxnOw5yMbd8cxrfDtLBlLLir0kZsje5Bwj1CtiapJSYFwJYcKiekA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340796;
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
	b=gQC1+Z0RLuaMrS2Ho5T/8H2qiWcg0cy3mr7KyUVFGTl0szR9rGZc3VwaK06Ys+58pkL2
	 nAJA3QVtk21ox85iGows/WeEmh+pmE3w/MN5KqjfxlWvg4n2IHuwMQGC2Vwsb6FnuZWfX
	 Rhx9NBjg5bheohwN2ppO3notqJZPAXA6/7lkORowbASJDTxw4QH3X1ecXKiIZpuDzAKNb
	 bU/ljGn2vW1bL/aA+/4yK52nu5asstDvQKyR1Pyaos+El/gjPh8hq1+hSrRbLjShYWiLm
	 8GcV/hFo8I4+9c4PhY6iEPehtVARtJqxvAbNV66dUAu162/08GrchXJBCKz8qoD9KZg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCOZlcVJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340796;
	bh=zWYmH7I3omHK6vflNpu7PQQx9gjRXEiHlwXdYaMmIGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Mk4gjjpE7fNu76dZfilqef6Vb3uXoxPhjzQeTyC9Ct49Qg75TTLQ9BTlGKFfjc9GP
	 lUfX0bNgQ5XcqZdaMYIDKCG5csvi0PFbk7T/G2ZZbmpyU+36zk9egURA2Pz7TqvpfS
	 S7yGzLB4F/l1bwqiRN7l6LRjUngK3FRU4vKqWmEB/w0joh+ja4p6JH4BbcTTs1k02j
	 J3gU2E6sRNVhP9H3i5wwIeyKXpB/Mlv1M+Vtu5ujEOiNe5Apqqgsfe48cXAMLq7Tkg
	 hbZkLK0d22Ey6OPM442OgVaMkPNqXdv/7XaP5+2lwwR5JbawZxvUCTvRqlqLs4JCIL
	 wnvJyTXes5iGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B56A810D5;
	Tue, 15 Dec 2026 13:19:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E15EF3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 83E9A809A4
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rNxWfQRxob_r for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C707180806
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=DCOZlcVJ
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C707180806
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3ECA541AA8;
 Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5B8BC1F01565;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340625;
 bh=zWYmH7I3omHK6vflNpu7PQQx9gjRXEiHlwXdYaMmIGk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=DCOZlcVJMGQ9uGF4nb6mwzV3uYxzAyKSF82SBMlha/YYrrxcxE0HV5GmxNEQuU4Rf
 X/GV7R+MI4WBq2+qjPdzodgmMTlup86aD65R7BJWRXJDgVLUh46EMHOezq3xFiYLux
 910WTL9xOTcshtTrgyzc1Qbe2Wbbu5GhO5i0WXdkVuprjlXwdiRzaH/ZibFzvIi+kj
 nLm3pUX9sYmV6bN/6KQnUavYd7q9gM1LdjoK0IFtHuH3QYFUqzQqN1OK9mQktPGkbD
 8TcT/URbAvSqF1uuc9Deq1KrxpwYHdZdjb3aTonTROJOigjU7gcwIc4gW7GpQLd3Vi
 iwaBAjcsK7bmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id DAAC654190;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:35 +0100
Subject: [PATCH v2 12/18] expo: Allow the highlight colours to be set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-12-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=3196;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=u/pacKxcmUL1PlFhrmQG+szUgXABeW/qaFUZp6cKWMU=;
 b=N36V0eS66zDIeATbNhcvImqJfzbquJgQbUkpRxOMqKglLqy1aIas8CewQdhE0h6plm53WDjZL
 5ce//3/zOl8CLZWHyJQLFBVUVaWUwtINpDBkAWWU/HjcteavldHDzF1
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


