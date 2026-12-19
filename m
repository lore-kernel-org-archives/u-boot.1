Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6661606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bfOYfzOc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYaBxO87
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B1C9A822CF;
	Sat, 19 Dec 2026 14:11:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LkK2v9cgokca; Sat, 19 Dec 2026 14:11:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0F24082312
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689466;
	b=h5W4rwbja88+VR3PMhTipPbLqMn7HHUCw185w3op8FlJkGiAopPqWibYuTcBCrNffabb
	 s+Jr5XRMy976iyHkKvAvXqtp/oyssVFNppiMHDRgytXCcO+UddjFQTZTum2nYKddsY3D9
	 KVurv+FANnBz5OyJ6C5aBTceJ+PjOBEzzHEh2ps6e3mlfquc9+alaBz6BlKOpv7PJCW8d
	 mX5O5rzl2xMuqf4bUdVkHPbSFw/OFRgtDc9YXCN6PzoHYyES4TTy6BFkmOsrfLpQKTC4m
	 sTBWf2OI7JKowv/lt7PS7KUTbdPqPtNunZpcbD037+3q4/S/ICiMUTeT7HWI8oLf8EA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689466;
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
	b=H29iNE0FkyRmhjnL9BjHTIZ/p9UKqlS6JfjfL3JaxxWPUFV4ui6uaC7VJLrIxeMOoaJN
	 1sz24n0VTu8Xejw5nca9SkNgfvgl5CawgktTltHMtfqp9DuqVo/jDKz1F0R6eZytpjuLS
	 SeiQEnPu5T+D1PtLC8IiH0Uq2C/zXYnYWR3rrKxAMzsTpZqHE1sasjL/SNmQW0JfGyzpq
	 5p40QNcPRs8B6rI7vDaN6zyAuRAoChtHsBMcSY+LTaN2EePseAGdntZ6rKV/HJJ6V6EK8
	 BrVQNhz5jW1cFbndr3SlYhs2VV6AvsIAMVYVxFHohpVi/emzeCc8GJ84wbpokmsRb1Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYaBxO87;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689466;
	bh=NfC5nIUhZsNt3mSzdLdw7OTMa6u3P5WDzOk9qV2ZI34=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=bfOYfzOcohe966m6AX18tF2rou4x0sWOjrNG0ubrO2JisBjo3K6MGYch0WI62oAI/
	 hfUgRRHIu+PlHBm/xNlCuz4rvod3OwSxyIl1F0bEy6A/naP0cXFZysJetohYyKbJTE
	 n9K6Ttu06DSW7/+Fwwc9/xcOzmrxcOomrU6F/DeKRtRQkbgZzv76047SpMdg//w8Xz
	 Cyj4OTKu3QFBqWbk9Fm/h9qJHnoHDPwTqTVctUUy0VVrRbhbIOyGY8/qtOmr50NA+J
	 B3esLDiPesFFhA/Pmu0kvoLOQTNYeGXYCnPGEXCxJrfDSddw1QerwvgYU7Vvt+BpoE
	 iW3IkUeUMmyqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F24082312;
	Sat, 19 Dec 2026 14:11:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9479F3499
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 79BB582304
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CIz4nrmbIAsR for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DA2A182302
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
 header.a=rsa-sha256 header.s=k20260515 header.b=QYaBxO87
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DA2A182302
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3EBD6403CB;
 Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9A6881F000DD;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674372;
 bh=NfC5nIUhZsNt3mSzdLdw7OTMa6u3P5WDzOk9qV2ZI34=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=QYaBxO87m+P+2k287s39vVY5dRIJH2q/uboNEJhFr/nC3G/cS8HMWXD55HRIvvNrF
 7QYdIwpx6uzAMiBIJVLz99VxgZIOXGNfePERMeKaKn6FpblTF8F2dqB624Jq7IuhRU
 +u8uL409mnesV3KZpMAi62j1rnZPvkX8X4lXtm4SbgwaL2WFv2G3mPe+3DsdkrmD7w
 qRMEoRW5JWnnoihSTJv2v4JqUHqxMhHZF+tRfUix5+Z4jnWkY9zEf26SQFfZLE0alv
 2l4aQgJFk1WYOkj/hIEAJsZ+/STP8cTbdXavB+m8xn7xY3fOunRbWAFMV+dc36tCOO
 OaSq+CX07ZyGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2CCAB557EE;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:35 +0100
Subject: [PATCH v3 17/19] test: expo: Test the layout with a rotated
 display
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-17-c48543035f45@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=1949;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=kHFhoK2wlzaRJ6KkFv5I9LSvkkuInwiyWep4D/b9irg=;
 b=r/3K6m1TWriC60VWcmmyolch7w8NIggdPg2NEfrs3UX/AC86QxDLKIt1tLSncdd427ux/IjTQ
 7u+Fet1gXqdCXe2haCSClQWNU/ZwAlMBweCXumPiTiwo7B1MAP4zwUy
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


