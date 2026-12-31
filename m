Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38686606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Zo+ZDNXd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MN6K8aoK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 156B9406C7;
	Fri,  1 Jan 2027 01:46:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FgYaoTaNgSPv; Fri,  1 Jan 2027 01:46:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3DE96406DB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767997;
	b=PwA7ok0Vldjd46zurcSkRaN9M2RUI5B5NNJtPj2Z2umEC4vpTGiuAIis8KQ+4UUS9YWN
	 h9S0ADCPdjtiqKa72NvPz9e5iQ+I80i9sAcdylccNbLvmU3THtywxnD4u/KTB8xAK2KeL
	 mlaYR7QUA/QlCqb+pGnrIG+b5pJESCbr75mUtZVW0c8pyapmgVa6tE7PSfWMmy8MdS/6B
	 rTj8MNDZ++1F+6Uh+C3KO81EdcdC2lhGjmHvQu3WiljhcTxeGq/6zNF0bu/ImbeYX5Ucg
	 GLuICRbHQ7N65Nahc1Mh2968AM9c8GbBy97NQTG8+GvZpHfB17w5NBRVucHGk1f8Glg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767997;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=mvW6JqrIfuKQxhKJQB5oyrfGaA0VULRhkby2kILEKM4=;
	b=aRgakJkOc88pWE9Apo39bHtN7yAk52IccP+4Az79lOmdFKru7uJFDyHqIM3sUNQsudY/
	 3p5hKkJ2GVuPJ48HNVFLuIKHhLTTG9Udn/7oZwLX9WczMRWY/8cwNeLzAiQ0257FX8nEl
	 M1WafkknBvtGP8mZU//vDxCC6GRysZpxdJ0IibUoR6aqgGhZkOHSPuHwIEHHVezBMRwHL
	 XF/V9AIAE711hNUiFFkdSVfvYoVS001Uqi7ZGsCbC+byDGe3GW/BCFfQsqBs+mD70AoVk
	 WYMlxuofZ5UCZEzUF2g+0Vo4MbvhL9NqR4HWLelMxpIecn5Qi11jMAjnaHATWBqjRdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767997;
	bh=mvW6JqrIfuKQxhKJQB5oyrfGaA0VULRhkby2kILEKM4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Zo+ZDNXdpY2BdDUlJK4Y0qjb0Xg2KYGsH8XMEd2w/CbZZEAs3n3WE0pYubWxoyTrz
	 gLTi24rz8cBBypPPnwCoKZ5dWYPKfZcW7VGBY8WPZb35FkPQQgfpSbbsPoda3GyZB3
	 OYKwhFRNLt8TsJ/zKap3VKZXj2feSPdvDldbUhfA3ohAvghPpQD8O6sjMMZV0oOQRj
	 X30HdmEWg0j3alqzOCRmO1K5YsiSfBZ2kZ1V/9ksl9MFjtLo0CY2i0XuiURkIkn38i
	 zaHY/kSzynRpRUZDLmEBqz2obNWbrBkg6/cHfWluVnBwR+E2h3OJlzkoxExHBbL6PE
	 cjfnv7/Dfqlvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3DE96406DB;
	Fri,  1 Jan 2027 01:46:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 849ACF21
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6A6C060757
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3xXea0ePvO8j for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A8952605CE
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
 header.a=rsa-sha256 header.s=k20260515 header.b=MN6K8aoK
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A8952605CE
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E44D341185;
 Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5E1911F000D1;
 Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744995;
 bh=mvW6JqrIfuKQxhKJQB5oyrfGaA0VULRhkby2kILEKM4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=MN6K8aoKj1KIfaeb7sh+nQVtlvQppOneBypXvMw99OA359sgkXVq1V4mkj1i3V25z
 cqnd32RWpK41OtJFC2AX3JivWbgD2+4zpk/DI4BE6nwhmSqzFKLHgVlRXi9kHIntqb
 iMuS9NrKA4XckYLIcvwpdkBazzJ5RC2GDJVMrLrXR4RtkDvlBVFRAEyCTUfN3gDqwk
 OP5CxOPkPlN5YcFjiN9jH2DFThba5eQUTNAx4XsiFDXVb2pl2t/6L3TinqCPa5Fr2S
 HBQf+Cd18HlN0SwUjdv39631/cMejM07USROu/C3BK32cTD1lXOF6JEUloQDXmLWiD
 fXvkNuGJMB+kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E680C54EB1;
 Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Thu, 31 Dec 2026 20:23:19 +0100
Subject: [PATCH v3 14/14] configs: pinephone-pro-rk3399: add a DFU alt
 setting for the SPI NOR
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-14-6695bcd44f80@protonmail.com>
References: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
In-Reply-To: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Ondrej Jirman <megi@xff.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 David Heidelberg <david@ixit.cz>, Rudraksha Gupta <guptarud@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=1056;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=kXDZI1uU8Leym3B3a2Vx+m7gvMve3IsqrMTsceYRopA=;
 b=kxxQJ+cvlIfGxCLmKHU3E1XViaYUeNhvb78cb4dOLzrkoaBvWdBigujOadJn1g/o7BahIntlA
 B1WMJWmTXXRB55qwFUJS5ObkRjY6jBB7ubRHSCCDOCHDw6bHc7CuA4/
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 01 Jan 2027 01:46:08 +0000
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Define dfu_alt_info with a single entry that maps the whole 16 MiB
SPI NOR on bus 1, chip select 0 to "u-boot-spi". With this
"dfu 0" from the U-Boot prompt exposes it, so u-boot-rockchip-spi.bin
can be flashed over USB without going through maskrom:

  dfu-util -a u-boot-spi -D u-boot-rockchip-spi.bin

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
Acked-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 include/configs/pinephone-pro-rk3399.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/configs/pinephone-pro-rk3399.h b/include/configs/pinephone-pro-rk3399.h
index 9cd44473439..9e5d3800347 100644
--- a/include/configs/pinephone-pro-rk3399.h
+++ b/include/configs/pinephone-pro-rk3399.h
@@ -10,7 +10,8 @@
 #define ROCKCHIP_DEVICE_SETTINGS \
 		"stdin=serial,usbkbd\0" \
 		"stdout=serial,vidconsole\0" \
-		"stderr=serial,vidconsole\0"
+		"stderr=serial,vidconsole\0" \
+		"dfu_alt_info=sf 1:0=u-boot-spi raw 0x0 0x1000000\0"
 
 #include <configs/rk3399_common.h>
 

-- 
2.56.1


