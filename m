Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB679606A687
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 00:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=f4pDpRiP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DM+TapMF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5DE960ABA;
	Tue, 15 Dec 2026 00:45:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jxwHYmK6B6Y0; Tue, 15 Dec 2026 00:45:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DF43F60A94
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295529;
	b=AULxrUBZX0p5dwSAC0X36w8LdHQEtMth7xA0w9v3lCMQkWtGcfK1VKVWbKM7c6IwOwhk
	 HXq5v/SbJxhW9X4VgJ550QTeLtqjUKiMzJ3HP99+4Aoknl5aS3O0mSFY+HMRNlmZbHPfN
	 mico9JeOUgkfEDz/8jbLy8d7tXGHH0mx94RnE8MydMEB+cjasg2R//lCYcl28fh7ovVKQ
	 f7oPKE0dTvohcLPSMj+4ig4P86wyH4Q1USgthqtXVetpy3rBABndIvjUTQEGudY2XE7k7
	 g9QvqPd7iVkdafAXG9TyrPuj/rLTnpW0o0Mi4Q2XTKnBnvSZojSMSlbEWh4gsio5Uag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295529;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Ugmut8ZP/To7m8yTfSdhs8SkvZo/nuZnBsSiZSKI0R0=;
	b=SekGXhLlkjaJQ5zF5/XLQoC6dS6tDabr4a/d39PM8O7wjypJOCsbA7An7NhbLhNp6Uay
	 m0E11oGN7iDlQ8XU7N3nDm+th8u3JNW0GelM5B7RCos24A6TmpFwHoU0dLZOiItC2CBNc
	 iFq8n4mmMuUUas3emRG1kKPShflGwUd1D4d0ol8HWIWUk66ZtfJz3VHDdc3x/50XWIkSp
	 PjbZbgt5FgOV/or4D1QYXrltrLXxD8KAODI4NBrptqfaGBhHTonbOgm4RaA4qSoHPe9cr
	 JGUQu+qLU8/WzNchWe5oe1Zdsa34Xr75TJHNTdf76HipE3D1TljtEfVRXJ7QZLoX9ig==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DM+TapMF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797295529;
	bh=Ugmut8ZP/To7m8yTfSdhs8SkvZo/nuZnBsSiZSKI0R0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=f4pDpRiPoUg2Woo5LEjVPRiqpqwVBjNzBu1zbUUNRh4G/ErP8Azz5FvMCEWgSAnGn
	 jFUaOSj1B5caLfSuMsjcwn54Oz7/Zpml8s2yvRLH4wUnYtUMq84L6Hz+nQNceYx49R
	 ao8iRntm57N0zuGfr0MVL6kHoVl9FreW70xcEUjKJn/72TkjT3SuR+3ypwZl0JpxjU
	 MeK9qWulyP7Vsh3os7vws+Zu7Z/7oqxQoYvsBp3JGfx3G8L+ninrbY7UXRjRsjPuS7
	 E59ioaIJKWR6paUXfpulwXrLiWOiu8Q2Ny8v1KKNl3b0FYktG55rfumdQJjdLiEeYU
	 /LB3NMe8bzKxA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF43F60A94;
	Tue, 15 Dec 2026 00:45:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B36A24AB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A763360656
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KVh4oz3uUNxr for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 00:43:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 92642607A0
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=DM+TapMF
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 92642607A0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 00:43:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BF99A44256;
 Tue, 15 Dec 2026 00:43:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 23F4F1F00936;
 Tue, 15 Dec 2026 00:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797295393;
 bh=Ugmut8ZP/To7m8yTfSdhs8SkvZo/nuZnBsSiZSKI0R0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=DM+TapMFrzpnyp4G4vGLyTwPQnd5QNmGLgza1VGMgV2Z+NzMQtlh8rnTFQFpY1I+7
 o4J4prmK6GE9LiV6QBo7Q7l9Mbbkm+Crkhe6Iv2E3e5dW8ZnLRPgsofFsehHLFL6z5
 MTFby+OVsE0o1/Oo5RYN4XhNcglml9O3HIS27C5fCPrYLz21xA0Dbw4T3DkMWAunVw
 8VeacSFzcJUiZGvFm32/IGCJmv2olOmlcsh3AmTRpEbYtTSpDtysI4D12Bj57tGJBD
 OhMe0TPiz/LhNeyaRRORm62U44Nb72BHN+kPkjYxB4eAm5RCDyPX8LI3lFRj40qW8h
 U+7XuUtkXwZDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A7B2953E4D;
 Tue, 15 Dec 2026 00:43:12 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 01:43:09 +0100
Subject: [PATCH v4 1/4] cmd: button: factor out state printing from 'button
 list'
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-button-live-monitor-v4-1-c525e7dfac94@protonmail.com>
References: <20261215-b4-button-live-monitor-v4-0-c525e7dfac94@protonmail.com>
In-Reply-To: <20261215-b4-button-live-monitor-v4-0-c525e7dfac94@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, David Heidelberg <david@ixit.cz>, 
 Simon Glass <sjg@chromium.org>, Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797295391; l=1489;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=G2ZZtPyooP1/1b/1N9BEkKeW5+oi+l6gO1GEt0prL+A=;
 b=Th0p8F4XpcMv1JUbt1S+QUE3fC7bFdz/TrqPGSbTGGCtmnM2eRy3mM93ooNuWOaktzeCYcYtX
 knEA1NmvvahAyfca2lBBsTaRx7qI2zsTglfTGSfGZc/9o79UAXMZYDV
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 00:45:17 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Move the per-button state printing out of list_buttons() into
show_button_status(). This prints on/off, <inactive> or Error N
without a trailing newline. 'button list' output is unchanged.

This is a preparation for a new subcommand.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 cmd/button.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/cmd/button.c b/cmd/button.c
index 3e6db3f5b8e..da1bf1f6e3b 100644
--- a/cmd/button.c
+++ b/cmd/button.c
@@ -28,10 +28,27 @@ static int show_button_state(struct udevice *dev)
 	return ret;
 }
 
+static void show_button_status(struct udevice *dev)
+{
+	int ret;
+
+	if (!device_active(dev)) {
+		puts("<inactive>");
+		return;
+	}
+
+	ret = button_get_state(dev);
+	if (ret >= BUTTON_COUNT)
+		ret = -EINVAL;
+	if (ret >= 0)
+		puts(state_label[ret]);
+	else
+		printf("Error %d", ret);
+}
+
 static int list_buttons(void)
 {
 	struct udevice *dev;
-	int ret;
 
 	for (uclass_find_first_device(UCLASS_BUTTON, &dev);
 	     dev;
@@ -41,13 +58,8 @@ static int list_buttons(void)
 		if (!plat->label)
 			continue;
 		printf("%-15s ", plat->label);
-		if (device_active(dev)) {
-			ret = show_button_state(dev);
-			if (ret < 0)
-				printf("Error %d\n", ret);
-		} else {
-			printf("<inactive>\n");
-		}
+		show_button_status(dev);
+		puts("\n");
 	}
 
 	return 0;

-- 
2.56.1


