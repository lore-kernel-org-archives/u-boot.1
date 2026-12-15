Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E91606A31F
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zXiduFTG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arVC9PHJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A398F810F5;
	Tue, 15 Dec 2026 13:20:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id H2X3wWEQzQgD; Tue, 15 Dec 2026 13:20:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C667F810DE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340800;
	b=RuwWTuB79nogfeyZbobRlF2kLW9fCdcJ372uB9BIvMQl26ER9R5gA14mJfI0JpL3Pw/H
	 lokqJXtxG2zGJUO+orenr/+JDJF/qbpNYMPkxum4L+sOL1uwwbEtPBn/8UADzdEouyP1U
	 a3nL1BW2B3E7Omy69KtUevMR6hWQWY+OXbev+GtPaXob1QbqVAkgESFnuF0vU15s4JSNd
	 S3fHEZbHhIPyma2puQ5G3rg0oH+jKAEFr2CTLNFS/UMZT4OHyj6VXBkwrVh/1C0x0TE1o
	 voNMdf1rW9vic+rKA0DZokIMhO+p5Tt/oqGJH7nSleZYLXcVdNkCqxcW45k+ave3Ykg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340800;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=NfC5nIUhZsNt3mSzdLdw7OTMa6u3P5WDzOk9qV2ZI34=;
	b=YO8VOAaXmsLpk+6UOjlFUgb5Mq4pBUNaIrAUdTjhSnhFUlOrWxz5mj6bo4j8WBnid9Vz
	 LK4jPfam1olJV224ypNx8Y1piPsRTLuaub0QeDafCZ0cfVXx4q5W2bj5lxoFaA8U+imID
	 5T76/ofxLIKyvihh+644z5QK55IPBKXGtlkZq/RzTPDaCg1HJBHqggz/VbMUfMNcPjxSe
	 36Yp/Ccz6ul2izWnNk8xLweT3rT8qbPFGtnKWMgIwngcttukHa6k1CEicYuCLR51+1bNJ
	 1a5aA+9B3j+gFXR4l4uGm+/dzD32MX/sUrs6U4MzHgZvE/RY3EFe5W3hL8r+yuRbQHQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340800;
	bh=NfC5nIUhZsNt3mSzdLdw7OTMa6u3P5WDzOk9qV2ZI34=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=zXiduFTGY1OtziyHNiq/hZtnYl4kNJq1M1iYuaA0gA6Dciw52HJwFaT2ZKdI16PIY
	 7KKBwjqxeaR3ff90BPMAtpikAZFNvsRa+uiqwRCTrsskZ8iXSGJzDpqyDQjWkmWCxe
	 vHnRP5C7xJXcqFdsSj2yyXMToLMMzQWo+FyH4ZTzEO3d/uWTsxFVPGe55RfEShP/rn
	 gOCp0hIwTJkVuMOMiM6BhwpNDv+B/Pp1DGLVbut9ShDzyOv0OQF6Iu//KRKLRsUNk6
	 I87U9GDg0gxO5kNfFd+TRpR6xd5Y+RRO9SNpzeAH5zO4rV5dWrBybuaCPmX+P89jOp
	 jdtQ2ILXnyewg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C667F810DE;
	Tue, 15 Dec 2026 13:19:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DF6A64AB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D150E403DE
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0MG20qC6Jptw for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 44FF140384
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=arVC9PHJ
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 44FF140384
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7D06D45504;
 Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5C1FC1F01564;
 Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340625;
 bh=NfC5nIUhZsNt3mSzdLdw7OTMa6u3P5WDzOk9qV2ZI34=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=arVC9PHJ//xu1JU1g7XafMdz9c0ksN0BPXS8OIg16GRG0tBsyfhXiAwKF85+g6+0u
 OeFPj9t117JUFTKliuhVPWifCawfJfsUFn4/x5+dScF1oRihS1bQ/7k9/RN/Uix7Og
 VFhovcY2JFkTtBdpnBy0/WNQK94K3eTBYUEwjecQkaJeNZX34ht0NWsFPLgm4q8PQo
 uj2AMvv2Zh79IJxLvtURZhlwiLe4r9cLe7veBu1etafsjpYJCeYdQhuTIg9TP4CdQG
 CJ4RTM/tSat+Kd2E4OB6s2ERQTjARvd9Q3sSv5wRAUU2yt9zRmSO0JJwqcnBqSpndz
 o+8YatMGlNRsA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E24F6541A1;
 Tue, 15 Dec 2026 13:17:03 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:40 +0100
Subject: [PATCH v2 17/18] test: expo: Test the layout with a rotated
 display
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-17-1e92e78a87d6@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=1949;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=kHFhoK2wlzaRJ6KkFv5I9LSvkkuInwiyWep4D/b9irg=;
 b=/HxQIq9ckgbNePoWJsDW76NZS31LGRQh1i+Dn7e/s3sg9zhA9D/uqcqnFX2MBEhOtbQB/7vDK
 KfRjIrNz/wcCdcmhLFjzTIdY3QoLYlaRxE0dndTMuecv50lHIhfzsRM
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

Check that a box sized to the whole display gets the rotated width and
height from scene_arrange() for rotations 0 to 3.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 test/boot/expo.c | 43 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/test/boot/expo.c b/test/boot/expo.c
index faaae178970..9cc4ab40b0e 100644
--- a/test/boot/expo.c
+++ b/test/boot/expo.c
@@ -1332,3 +1332,46 @@ static int expo_bg_rgb(struct unit_test_state *uts)
 	return 0;
 }
 BOOTSTD_TEST(expo_bg_rgb, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);
+
+/* Test that the layout uses the size of the display as the console sees it */
+static int expo_rotated_layout(struct unit_test_state *uts)
+{
+	struct scene_obj_box *box;
+	struct video_priv *vid_priv;
+	struct scene *scn;
+	struct udevice *dev;
+	struct expo *exp;
+	int rot;
+
+	ut_assertok(uclass_first_device_err(UCLASS_VIDEO, &dev));
+	vid_priv = dev_get_uclass_priv(dev);
+
+	ut_assertok(expo_new(EXPO_NAME, NULL, &exp));
+	ut_assert(scene_new(exp, SCENE_NAME1, SCENE1, &scn) > 0);
+	ut_assertok(expo_set_display(exp, dev));
+	ut_assert(scene_box(scn, "frame", OBJ_BOX, 1, NULL) > 0);
+	box = scene_obj_find(scn, OBJ_BOX, SCENEOBJT_BOX);
+	ut_assertnonnull(box);
+
+	for (rot = 0; rot < 4; rot++) {
+		const bool turned = rot % 2;
+
+		vid_priv->rot = rot;
+		ut_assertok(scene_obj_set_bbox(scn, OBJ_BOX, 0, 0,
+					       SCENEOB_DISPLAY_MAX,
+					       SCENEOB_DISPLAY_MAX));
+		ut_assertok(scene_arrange(scn));
+
+		/* a quarter turn swaps the width and height seen by expo */
+		ut_asserteq(turned ? vid_priv->ysize : vid_priv->xsize,
+			    box->obj.bbox.x1);
+		ut_asserteq(turned ? vid_priv->xsize : vid_priv->ysize,
+			    box->obj.bbox.y1);
+	}
+
+	vid_priv->rot = 0;
+	expo_destroy(exp);
+
+	return 0;
+}
+BOOTSTD_TEST(expo_rotated_layout, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);

-- 
2.56.1


