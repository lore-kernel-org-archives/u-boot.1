Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECA7606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RLi/S+OO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahiHjG7w
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F3AF160669;
	Sat, 19 Dec 2026 14:10:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6ye_iOLwkOdY; Sat, 19 Dec 2026 14:10:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2FF9C6066C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689455;
	b=K/hcAWVDBg9C1w58Pl6kpGJBmSkdjGjopapsl8DzcQQsZ5T9k12P/1fev0FV9MMeZfdO
	 QB37GzcAA3BgIkary/za1dcvnalhLWTnE2o5KhJqh8h6Z1HMjIeOx52obD1Wxx427xgRq
	 HOScAFJ5C4IQgzyvY4v8Lkr7oNTZJ3bx24gSj3xyRcGNcv2V3WppHfR88UrlUzBlv4y7z
	 ad0X3wJvXBVJCVt6rACQ2170ORqMX9g0APy68pkV58GbTmd4+8WHcfSS1Rd/gosp33lTm
	 IXFxqKB3Ts+lcjjgU/M3zAWSftmYlhH/S90Xbaayvcu3/S87DugqszDoK03pL55plMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689455;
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
	b=SHlJJHbpHDZ0lg7Zm721aIgo67PEbB7R7stl1Gcet6uYjSiSpPq28kftgtDuDio2IXpG
	 dUc8AKisCh8k6Q40rI6THkPMCWK7fum4V3u0PRfqXVLaH/Au8qClrPUlpBP9qztF4ScHU
	 WTihQ/L8mGbFsFaEU8EfMfyY872pCq1DXQZlg7VcyNtV7Ioh1Utr/MPunFw9Lb9M2PvVX
	 H4/K9RXjUrtMN62ZCADmclu07aUOs/9i1jBlTfB1yv9FxRGxXR+cAxMWUcWJ92/imLexc
	 Qz/NMpxVmzwlC7EKz2q+jl3ySgmX56jBFJ1lmdG2eqIDLx81j1AKr1QecLoMC/14e/A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahiHjG7w;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689455;
	bh=gsviO5UZ/To0nN1lVYxoMhKnPkt0OT9KtROleNFeG2o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=RLi/S+OOoQeqkbyuXkoRcy3Qymi6HYLUdYjWmfOWxwGxsM3okAgDqu14WQXLeFQFb
	 Xrj2M+4lOs30zDROGXU4SOqFJuXBN+nIuyhoCVlZyOLMFneOkWscYUNJRh3s47fjID
	 kKp7712DwIq8rnMyCPh6dnEswJ6BneYx6i7Fq3TrhHq2ZX+EO6Loh6FKugQubb2HnZ
	 Ms9/XObqZRks6FW6czEwTEKP2NIqLcpGCoAV684WBToLm9m+kmzOuxoWOw7gJ/N5RR
	 nAwkSqivBYZhC1DoJ+sDBFprGiPvB1MszZIwbBF+6RhjIQaarSZo0VloEby0BuZxWV
	 iDwXqF0yTERcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2FF9C6066C;
	Sat, 19 Dec 2026 14:10:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BF0F2A8
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 611E46067A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id chIxFe_ZA8lh for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A55BA6068F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ahiHjG7w
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A55BA6068F
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4ABD343B18;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8DAEF1F000DD;
 Sat, 19 Dec 2026 09:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674371;
 bh=gsviO5UZ/To0nN1lVYxoMhKnPkt0OT9KtROleNFeG2o=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ahiHjG7wH8JiksmZb94D6TtT7ESFjf05Z9ZHthd5xlSkCkbk/runSOqKsQfijdVTM
 ESAdROpeFiZwZs4IzWDLD8iGpzWUy5IyUNdTplFbhVKMQ0v9S0VZE6h4wZ4S02pXUv
 flKRcpxpoW/gaLv1XaldbrmCnvcX7FzyZNXIlbsaTuGV1G62tBF+6/UrHE2pdouj19
 TzlVbJlyN3Vv6mS37UQBd7Uaa0NUav2O8/cuZYkDsOOzkoZneMgLlGPJnmm8BSNrax
 qYS7Bi6ehGmA0dtiqI0OV0VeO+wDX4UVyE8zq+PvjTN14fdFHG+mG8WZpnOV1vr+Fl
 RTyjT6BroFO2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1C42C557D3;
 Sat, 19 Dec 2026 09:59:29 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:26 +0100
Subject: [PATCH v3 08/19] expo: Allow a text object to have an RGB colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-8-c48543035f45@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=2994;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=eCtbgBb68vckPEj9j5uSHD/r14Qh5ZSZ3y7aFtlsBFw=;
 b=Ecj6icR1eF+IDVvHAWUzm/0SCo+a1U7NrBuU8qL6E51Nk+l2C0Z/0p8QVUHTqkPo6AJ/K2eJI
 zQxfbwHB8McAiBArO3dtd6Kvo/7f+VwoOCkTMq6T1MmGxlDmhDQB7Ka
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


