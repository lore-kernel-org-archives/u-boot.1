Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99748606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rY0KiMVi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHLCBixH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 760B88233B;
	Sat, 19 Dec 2026 14:11:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bZidCuEyMX81; Sat, 19 Dec 2026 14:11:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C190A82337
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689470;
	b=fnaG1f+Tc8n4MpgIzWr0SQL/Gi0QKXC/xM9CZyKW9vi0gX1WuMCEypJDqE6E/mECSQzx
	 +IXfzvk0a1zNuPhyGtaEyYcdecVDRPbpGexr30tfIhGgMVpOlWX6MXYuQz5pjsqG2/b8e
	 X0K8JpqNMbVC5vyfFfAYI9dZST0bswp4N3/ND9bxMKmNFWNVMp93J6o2oNVrUoYCwrQ7G
	 h6qn+liz3VxYqYnlxzdqOy7YMIvM3RoEqSsFiWMJtv/bwwJVb6lIzbZPeA8IC+Gm15oMY
	 s9JPcGuC702qsNlE9ujQBvfYNGEyQlJMw7SX0x0RjcHBsB5nQ8KdZRmnmhG74pCfJvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689470;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=MpX+kwqb61Xj5sVZWmJGBnZ0LNwIYjBYuvwjzhU5m5s=;
	b=eqGd3a509Ojt6UAyWq7QCJaMaEefLjMtZuV3UcATCziTRCaMS3V93cPW37klUiUL81V0
	 yXkXxzCY7FuaVOt1wlFX5EiPo6Tgl8ve2d5qCrv2EA6cujmejPumBC2Ip90qxDe41cgqY
	 Nxsr5ScdzaMqeHqpWv9tqX77RwS0Fc7D4955GKUERW/pJ/jlQBiSiwRyETceAtcvv+uVw
	 8PTvQyoBvwo5L5f6U9lQhOPwrYPxCEg38GfYHMq5D1nw9ZjOk/xfVqMcnsV5Ocajepcnr
	 7Cg3BwX36DmPGrje4ANsoZbHmj/aqk3bZ94i2UDbq2uSmBbc5zfKGKiHrJfdt3zdenw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689470;
	bh=MpX+kwqb61Xj5sVZWmJGBnZ0LNwIYjBYuvwjzhU5m5s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=rY0KiMViRfKY8qmq/ZiqFY81HhxPwq5M1HBynEKXieQXaENWkKoJ0J77T5tzaPQHK
	 /xp3rn8+TX9PAv2Tyb8YoUFvP2lxNEAH9rhVO6Bv6HTMbCZ8qXlzZ9HrjslMReqfCp
	 MFdNddBmd/D+xljcI9VJtZzPSolV0x7ILs2wudReWaB9gGsLAC6lEDjjZBiR8FSqEB
	 /j7H1hjzTwgqQP7dDNGDX9dncg5epHKmsj7hv36Zgjm+2wPA2xr6gW5+vRHLbr+7EA
	 EtOzVOXiAYqg13pGHpcBoakJXfffG4edbmw4kdr3YLTgnGYBYGYJuW9ZRj+l1TnEan
	 N2+Qr3uOH4HNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C190A82337;
	Sat, 19 Dec 2026 14:11:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C6F841A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ADB9060675
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mb4as6zw0xkD for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 156636067A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=nHLCBixH
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 156636067A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D1A02618EE;
 Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 12AC91F000DA;
 Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674372;
 bh=MpX+kwqb61Xj5sVZWmJGBnZ0LNwIYjBYuvwjzhU5m5s=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=nHLCBixHclMbjpgLt0huljkBykW5eqVhOPnYvfiHLnxyiS6kfT4JZn76AJJJNnsMG
 CKSWHWcGVo7ZLqklzEWA41Oyg525aX5Br9Y+s/TNOp5oZZXGn7/VaJ5S9F2w8sb+9M
 ARaWMPT6TFpKwXq3euL/yd5OpT/WpoWy3ACPVK9vrHdTa0Wf/POnVro35s5GM10ZNy
 B+NwCD6ZXCQ5GHdR7gHlIzIGFRjlUxAC/vPtqlmTmyyo2sk8UnGSw0epcsrIZx56tE
 mP+9MvHqF1yaUKiXgXVHLdy32RkxwxpgKWXDj+egjy6dv4C7+Kauf9Xiduz6th9Fst
 u8saWmEV0pTmg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 9905F557F4;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:37 +0100
Subject: [PATCH v3 19/19] maintainers: Add EXPO entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-19-c48543035f45@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=794;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=iOjDkyQD39s5iBX/qG2z8CLUzm6USMcU/8C4gj9qdbA=;
 b=AQSkXw4M1dRHrtx+sSW1eVhNsZdZaFzk0NIuID9TZC2e30TO7bxrbYWiF1XHe3jo3ynpM3501
 nxb2kxnwXLRAsSYDDdxnHsTdTOiT+qCa3VCPbjz/6re8EFnLDhSFkFN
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

Add a MAINTAINERS entry for the expo library covering the core code,
builder, scenes, tests and documentation.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9fe9534d1f1..13e3e943e70 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1027,6 +1027,17 @@ F:	scripts/event_dump.py
 F:	test/common/event.c
 F:	test/py/tests/test_event_dump.py
 
+EXPO
+M:	Petr Hodina <petr.hodina@protonmail.com>
+S:	Maintained
+F:	boot/expo.c
+F:	boot/expo_build*.c
+F:	boot/scene*.c
+F:	boot/scene_internal.h
+F:	doc/develop/expo.rst
+F:	include/expo.h
+F:	test/boot/expo.c
+
 EXTENSION
 M:	Kory Maincent <kory.maincent@bootlin.com>
 S:	Maintained

-- 
2.56.1


