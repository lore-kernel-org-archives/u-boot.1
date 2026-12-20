Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E83606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oe3jEWQj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErP8xKQo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9734460653;
	Mon, 21 Dec 2026 02:54:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gMjIXHRUW5b6; Mon, 21 Dec 2026 02:54:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CBC9C60622
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797821670;
	b=VQEbKvKCiwXUSIevIAhHIJa5y/DrFnusftnuzOq0Pq/0HKKHY0EAq1mGpvwWlq6utn2x
	 IpgbxW44Amb6pGrmQysS6bZmTkzwskr+v1fTlxKjS7p4s/6ITuxhRiid9I+tYKDnPtnBp
	 P5xDVmbF2qK54FWNcREAN0OgPCMFYZ+joGY01SYz1fXRqSiMrsL0d/FrQrHh7QLf3Q3h1
	 o++euMGEw55y/mwx+F2tk4pRaJxKZtnjb/snDiQJQgfRfEmcFmIihnib5hQkTkgZDuO1s
	 xBIVvGoRkFDP9b0gwA98AvCc+VUObspkG1wYOtyPll2mkQuDaBG4qfbWqJTRyAl5www==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797821670;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=ggNLrnG9r5Gbe0sH6KBSJHuKCyZRKR9yi2VepqT2kGM=;
	b=B43vC/trfTsMBUCKKfK3XXl6EQeXiiXUlisWSEjOtT+kiUuQ6/xTtnCba1zgNwR73DQ9
	 wdd6XFNHUqmCrm2VxpVACXrKKXNx2NVco4CyQUJJfiXP0DqBkqnUQP+lvBVk1gZn8ltsJ
	 Pm2V2MlT1k2QFY4HD/h1NgfJSdMfSmzvgf08+zEOhMGVkCSed2A3ItzV8iitlr27xZXsh
	 BwW2aXGpEBYaCLzr6Ed6Bw9UGZBmYlxzsTOwXYOw+QWrAxwmw34EPYCvDrRYGcayWaHoC
	 7wcGeBJCYDmRGJsgafXztUOQRdIV9ODS8otFaTZl4cSLfvSIwj9jUmJNOTI9ckWKVRw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797821669;
	bh=ggNLrnG9r5Gbe0sH6KBSJHuKCyZRKR9yi2VepqT2kGM=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=oe3jEWQjcl9AFTWSIasXsNG45/MgJQExjZIMFyASmdvJRXzlg3moZprjWrB5/qxxJ
	 HU2vORi7YCVXZ74/jhxDyOdzqoGr76V2CvKzsoLFSIVzlUscHQ4ZyzxFRRG8fI0lUk
	 tUILpez1zovTCi5piBlnu0lZhZ6sL2+6uZAzWtOjUOxebW00hhnYVoF6yA7xN37+X4
	 mQanCtvgdhqiUHy//naTQBNbbMrJjzL1nPk8PGV/fcETjCip/rxDqtZNGGBxUerPos
	 bZO1eUeb1KvcoVRVv884QKP+zdRIvFrRzDMCpEEsHZ2FJdQAM0sG0JNstz2o1VPCPC
	 zZbu6PNyGiYCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CBC9C60622;
	Mon, 21 Dec 2026 02:54:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B737DF3
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 22:29:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9D29E80C93
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 22:29:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 80wAr5fE7B15 for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 22:29:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C2FDF80C8E
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+me.flaviutamas.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ErP8xKQo
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C2FDF80C8E
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 22:29:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 020D8416B5;
 Sun, 20 Dec 2026 22:29:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6C57C1F000D9;
 Sun, 20 Dec 2026 22:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797805786;
 bh=ggNLrnG9r5Gbe0sH6KBSJHuKCyZRKR9yi2VepqT2kGM=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=ErP8xKQoPtdRi31JyL0hfofIY+zu/5CuZD/vtjv0BFWR6VQoO1/cY2kR1ab2D3bPW
 jg7uec0Z2JMQL9Sat58T35gRdTGjxZHtj69PxUoOq8gczKTKdt6xbP64+UC5i/syLR
 fDdOOCdyIB4jIOE4ZBNo5jUSiBJ60lttokW8qA16qnRQegf3sUy7qXHhLKPh5KiV1T
 RpvyV+eHeNebnB5er4bRG9lmL83hCrOpzvnqRIpYDEwRdm+72705BtWC9Rg3GqgXRf
 BNB3rnlSLh5LfIfh/ACihMowbXMnbBVW+nKoA3K7TZXM/olgQNgYhFvkA5nn7P5nR0
 Frlij1RrLUI5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C15CF55DFA;
 Sun, 20 Dec 2026 22:29:45 +0000 (UTC)
From: Flaviu Tamas via B4 Relay <devnull+me.flaviutamas.com@kernel.org>
Date: Sun, 20 Dec 2026 17:29:44 -0500
Subject: [PATCH] usb: xhci: Fix USB 2 root port disable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-b4-xhci-usb2-disable-v1-1-269887b5647f@flaviutamas.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ6CMBBFr0Jm7URoTFO9inHRaad2jFTSAUJCu
 Lugy/fz31tBuQor3JoVKs+i8ik7dKcGQvblyShxZzCtsZ0xLdIFlxwEJyWDUdTTmzGSS45sSu5
 qYVeHykmWX/b++LNO9OIwHq3jQV4ZqfoS8jFNg46VfX/uvRTYti/kemp5mAAAAA==
X-Change-ID: 20261220-b4-xhci-usb2-disable-db8f8b6ff896
To: u-boot@lists.u-boot-project.org
Cc: Bin Meng <bmeng.cn@gmail.com>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Flaviu Tamas <me@flaviutamas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797805785; l=2257;
 i=me@flaviutamas.com; s=uboot; h=from:subject:message-id;
 bh=GHlFdqK1eQGqYe3N3hYkRFJ5mG9RpRpWECfFI7wnsIU=;
 b=jy+IW7zHBf1EHcrq8avYcZuPBUI+Ue95GgQjScYnjFzXTXVYd8EC8QbLnr2TIz85p/LlGWWLY
 6+u8AIFookLCbyhmGMQZ4wW4PzUSU67EXPMtpkTPEwgWcfdQpBt/eYn
X-Developer-Key: i=me@flaviutamas.com; a=ed25519;
 pk=E+RiP065PkYvLT/t/cb0UFAD+xR4Qqcs6OLoYcQXMoc=
X-Endpoint-Received: by B4 Relay for me@flaviutamas.com/uboot with auth_id=1944
X-Original-From: Flaviu Tamas <me@flaviutamas.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 02:54:28 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: me@flaviutamas.com
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Flaviu Tamas <me@flaviutamas.com>

When enumeration fails, usb_hub_port_connect_change() sends
CLEAR_FEATURE(PORT_ENABLE). The xHCI root hub reports success but
leaves the port enabled because it writes zero to PORTSC.PED, a
write-one-to-clear bit (XHCI_PORT_RW1CS in include/usb/xhci.h).

Tested on a MacBook Pro M1 Pro (J314s) with a Raspberry Pi Pico
connected directly to a root port. The Pico firmware deliberately
stalls the configuration descriptor request. With Fedora U-Boot
2026.07, GRUB read PORTSC as 0x603 (connected and enabled). With
only this patch applied, GRUB read 0x6e1 (connected and disabled).

Write one to PED to disable a USB 2 port. A successful reset enables
the port. Reject SET_FEATURE(PORT_ENABLE) as unsupported instead of
writing one to PED and disabling the port.

Leave SuperSpeed ports alone to preserve unplug detection. See
xhci_disable_port() and hub_port_disable() in Linux v6.12.

Signed-off-by: Flaviu Tamas <me@flaviutamas.com>
---
 drivers/usb/host/xhci.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index c3986dac3e..0c7d78b34e 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -1065,10 +1065,6 @@ static int xhci_submit_root(struct usb_device *udev, unsigned long pipe,
 		reg = xhci_readl(status_reg);
 		reg = xhci_port_state_to_neutral(reg);
 		switch (le16_to_cpu(req->value)) {
-		case USB_PORT_FEAT_ENABLE:
-			reg |= PORT_PE;
-			xhci_writel(status_reg, reg);
-			break;
 		case USB_PORT_FEAT_POWER:
 			reg |= PORT_POWER;
 			xhci_writel(status_reg, reg);
@@ -1087,7 +1083,10 @@ static int xhci_submit_root(struct usb_device *udev, unsigned long pipe,
 		reg = xhci_port_state_to_neutral(reg);
 		switch (le16_to_cpu(req->value)) {
 		case USB_PORT_FEAT_ENABLE:
-			reg &= ~PORT_PE;
+			/* PED is write-one-to-disable. Leave USB 3 ports alone. */
+			if (DEV_LOWSPEED(reg) || DEV_FULLSPEED(reg) ||
+			    DEV_HIGHSPEED(reg))
+				reg |= PORT_PE;
 			break;
 		case USB_PORT_FEAT_POWER:
 			reg &= ~PORT_POWER;

---
base-commit: 901903cd41243df6d3c0a724cfe50d504e87ec3b
change-id: 20261220-b4-xhci-usb2-disable-db8f8b6ff896

Best regards,
--  
Flaviu Tamas <me@flaviutamas.com>


