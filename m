Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47144606A693
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 00:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tlURLw1K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5v6nwa9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 933CD40629;
	Tue, 15 Dec 2026 00:45:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DRgYPhKGweje; Tue, 15 Dec 2026 00:45:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C989640621
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797295521;
	b=HMp2fFABIgze0aZCbV6woTV5eUwLWGteM5bR6HNtejbtitlrXLcjSb3L5RLYHH+5QvaH
	 Kd9BIT4Q+60mXaFcrsgV6fNtMcS61eUipzFibmM8XoIaHawsuPfpWT1BaEbGdz8Nf0xx2
	 +tW5L52I0L5AQRqWyACBHHluKLX1PQTiwFSpp6DWCrcWU8CdEt5L9izwQEBf4Zf8Ug38p
	 ezZCqMUHm+unUNQMVUP0WmWsE9TgDQtnRK3roETHYgNU/GeTjQv5mxpZHiOFFSrWWJAun
	 8ysSJbWRoCq5h7VgDKfBbPEKhGp/Lq33NwMO1eDYf4RiKTDHSVi0xnFu7b/d2VGpw4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797295521;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=ujdB4/ggl2OvpuJO8D0f1G45RnhkXp8ldQ83NAuCz4I=;
	b=PZZUAgBubP3IPyJxeeApL5JHWoCWQqFa6qsNylTegIeXq8hcA1MqJot19kXR23RHH0iv
	 dBQhNMpAl2bI73ni5kJlZt2Lfmw79Gp1OYVpYkqTyFqAxefljztzVirPzB8mDlNIPPZMU
	 b9ZeCYENswcxZ5WPJXEEkjuTnVK6KC6OLR5HPOYzDcV+STYfRvL9PO7KZP3caO+BnHxQz
	 zMyx7z3UHybM/ERtHCmqvAHSqi+w73ABr5e3qcMV1GIGBpa+2l9KE9LlqCymejEO/z1cF
	 kRz/xwLZ+26gfPJBMk4i0LbzqHFfbLzRMqzGRvDYocCrrWvYYR+VVhJlpMISKjG7Ihg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797295520;
	bh=ujdB4/ggl2OvpuJO8D0f1G45RnhkXp8ldQ83NAuCz4I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=tlURLw1KuWXgvWJBR56EZVhT1SBDPMTIBe9KK1fr6aGd+h7gmF6yssDPJEIShcPRj
	 3JmlASah/dCzhlPqHIRTjUZtPoVmXdjrl79Spln3yaG5+DK5nQf7AllMgDqFAojn0y
	 /EJXnH+Pg+Y2EzIHRcw/KL8VzFgjfqHYOM38MLXDfnAPRN4VIzGTQ5lRv1br6E15v4
	 h3ysHsC7trY9geZzkZFj67JeoGjjQ2QWIDa3aGc+X+X8OLYaFY5JW5C3oDdMu0XHpF
	 WVc9IDbxuubwN94kJWUeAxwmsv2UkYgbjr/tvGQvY4OyYYbZPw9yzU20DrARwRZfQl
	 fFa5iIt+2NU0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C989640621;
	Tue, 15 Dec 2026 00:45:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AE95F1BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:32:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A0829608DA
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:32:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id REemyWuPGQ51 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 23:32:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 02F1F6089A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=C5v6nwa9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 02F1F6089A
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 23:32:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E383B4005A;
 Mon, 14 Dec 2026 23:32:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 49A4A1F01565;
 Mon, 14 Dec 2026 23:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797291128;
 bh=ujdB4/ggl2OvpuJO8D0f1G45RnhkXp8ldQ83NAuCz4I=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=C5v6nwa9K/r6n9BseryJm1KoRMlJAGnpC6TCqeRWl3ai5GMsaab9LUoG0ViPpI/N1
 5hmp0cqqzkV62Gq4PDlMkSt9xsZ6aQ4cuhKa9sKJ5zFM/diPpIR6LYSn2P6quwoC6d
 nW56yrcW3bwefeddsWzG7YxWXeVR5TakzzXo+PJKW0edxe+sSipMF1760NkH+R7r3m
 zbeh9yUSIX6ZrAVEQWD77BTrxOcwm4XOaH/KioXFcNETD/YJ9nVYl2R28RJU+1yecq
 XlSAe4Q77zXyOhBb1HWTCKZRrBNeUsLaY5GABw3UGJejsPPTg/d/6nweAGXV6livXQ
 7KfByP/Lcv1RA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C60BF53DC6;
 Mon, 14 Dec 2026 23:32:07 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 00:31:46 +0100
Subject: [PATCH v2 2/2] arm: snapdragon: export kernel_addr_r_size
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-dfu-alt-info-env-expand-v2-2-c3dd6447f5cd@protonmail.com>
References: <20261215-b4-dfu-alt-info-env-expand-v2-0-c3dd6447f5cd@protonmail.com>
In-Reply-To: <20261215-b4-dfu-alt-info-env-expand-v2-0-c3dd6447f5cd@protonmail.com>
To: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Tom Rini <trini@konsulko.com>, Sean Anderson <sean.anderson@linux.dev>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Antony Kurniawan Soemardi <linux@smankusors.com>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291126; l=1384;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=S7LtB67lALOV4x6qj/HYLgEhmIgYAV7MkF27YJbTtP8=;
 b=xB+Rd1AirUW9stMO1rj6KBvaVqeVhtJYlD3+1x6nchA2ms07tksQksfXF67aXIP0E7SMqnl3v
 +MvsCYO8vsaAqQl3YsgPKpZvGDO+xxDEv0c1n/VXNgGW4+f/C7EPuUu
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

board_late_init() allocates SZ_128M for kernel_addr_r but never
exported the size, only the address.

kernel_addr_r_size mirrors the existing kernel_comp_addr_r /
kernel_comp_size pairing already done for the compressed-kernel
buffer.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 arch/arm/mach-snapdragon/board.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-snapdragon/board.c b/arch/arm/mach-snapdragon/board.c
index d100315387a..942907fb536 100644
--- a/arch/arm/mach-snapdragon/board.c
+++ b/arch/arm/mach-snapdragon/board.c
@@ -386,6 +386,7 @@ void __weak qcom_late_init(void)
 }
 
 #define KERNEL_COMP_SIZE	SZ_64M
+#define KERNEL_ADDR_SIZE	SZ_128M
 #ifdef CONFIG_FASTBOOT_BUF_SIZE
 #define FASTBOOT_BUF_SIZE CONFIG_FASTBOOT_BUF_SIZE
 #else
@@ -403,9 +404,10 @@ int board_late_init(void)
 	int ret;
 
 	/* We need to be fairly conservative here as we support boards with just 1G of TOTAL RAM */
-	status |= !lmb_alloc(SZ_128M, &addr) ?
+	status |= !lmb_alloc(KERNEL_ADDR_SIZE, &addr) ?
 		env_set_hex("loadaddr", addr) : 1;
 	status |= env_set_hex("kernel_addr_r", addr);
+	status |= env_set_hex("kernel_addr_r_size", KERNEL_ADDR_SIZE);
 	status |= !lmb_alloc(SZ_128M, &addr) ?
 		env_set_hex("ramdisk_addr_r", addr) : 1;
 	status |= !lmb_alloc(KERNEL_COMP_SIZE, &addr) ?

-- 
2.56.1


