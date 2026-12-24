Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C368606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 07:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bE+ZnjRb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDZEqtkQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4C2D440CFB;
	Thu, 24 Dec 2026 07:06:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7ouFYFFRFYDy; Thu, 24 Dec 2026 07:06:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4E38E40CF9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095973;
	b=S9U1wCHPCln6K+PyF4UUqf1rvCyRL7yjCCDAB14uGe3cYE9NyBXL1D4w2v84aBVSzPTs
	 cpwpe5BWzchB7yKqTplgTSsRjOEB9dYZHHKk+OmFPGXg5RI+6fls9zjVdNyq27KRVSIUh
	 ueVQppnSzEfNrt9oLKeIFAq6COxoaVHnL3vIUz8M41TsAnSd87FZaQzMJONlybAjqBmU9
	 TH+dE0sWO9HTgmkd4B7n+6spTcJ+xG1OrqWTtoSMNiSrOAdwlkoPikzK1NMLdD+JKOh2g
	 UDkzTX1THAoBp/zOKE9/5uSqX6S/sEtk8NL7h3KMGnKgqabVryrvAkipwQw21nkWKFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095973;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=h9U44hNb4pWjbz4+aZZ9V3eMvOjHwsCLrz9pr1njDbk=;
	b=kG1ujuWNrreADN7ufWwdbMYODIbkpgPAKC9qNCWh6XK4e3BY6dZ1HIGikByVZcgakE/z
	 XiKXwSUKgWM67qqSJrrr1Y6OTnYCfk7YEql6qj/amP3gq6UldIOSXzHxkoGbQSMoDHyke
	 rM/WxQJW1co9TVdWjjNMiUGAqC7hvNmF1wxisTiLrll1pwu59zMYnksWv+pS3v16LgqVA
	 ESRSmaE1WrJc/iT1ltgpVZ8gx19pKSoeod/t8UU7ErmZTEQ2gUypD4QS1F2Zk/zkP15QJ
	 YfH4FHsZ6ZYUDCdRK8h0F/w8tVf29EYX2dkPgHz7dYslFATb4qjv8hN+70WkqTSW5Sw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798095973;
	bh=h9U44hNb4pWjbz4+aZZ9V3eMvOjHwsCLrz9pr1njDbk=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bE+ZnjRbv82434bHGdR2/1Y6Nntxlfxg+KHzhQSJy87/JKhdqjzPMbIMbanXXQ7L2
	 T6xkIXcUI4rUilpi/1gtG+Kx339Di9JGl7AycEjAQqemWVvy/8h2V7RSfZg3yGlQon
	 hqF9tr3AwQxhDjFvmuatXF+wHKYZqz3xA85y+43FbTckVa7PxYpahGQhtLcETTOoin
	 UhSty+cq7XO45hBuEG6KJGdIUpgHRIHfBmod76vq7btlSW622+62+Uc5TZsW15+tkI
	 FlGpoueQm/VyudrG+EzU5u6S5wFScpm+Tr90l4m/nxwApBUz912EvXsufdnREG9Px1
	 7Vucjy3UqvASw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4E38E40CF9;
	Thu, 24 Dec 2026 07:06:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 12FB12A8
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:06:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 044DC60BBD
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:06:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G5y3nl4ttGgf for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:06:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ECC1460B8B
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=linusw@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=EDZEqtkQ
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ECC1460B8B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:06:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 80769612D8;
 Thu, 24 Dec 2026 07:06:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C7C1F000D9;
 Thu, 24 Dec 2026 07:06:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798095968;
 bh=h9U44hNb4pWjbz4+aZZ9V3eMvOjHwsCLrz9pr1njDbk=;
 h=From:Subject:Date:To:Cc;
 b=EDZEqtkQJ9lIdni6ip7y+bkJSIw8iNV1HtMbIw3C3oZ7nvlrswDQUZ5nfHf7YQlYE
 yLd5YgW5vZpPNtwJ4nUPsoHyC+tSK0zwv2N7tYr8NzJ0o7oiNSJZ8Jh3y2zzGjNxU/
 LxILPYMKNbhSW9d++rdJPtJBUjgZ4G1/JArLc+htYt01bY1wKrPwA1JEwGJG/ILpLK
 ryWEPzIoRD6zVIyxhLymeU1QpakmEmB8B/6A4kVQe7owtytlibIR5QAX7IolJWkU03
 TM9WmGLySPvBTMQOZdSEi+2ftWHcSlLoDQLMTNr+fOR4sDc7+TIrI0OkUE1bS8pN5V
 WNOYZi/zP9dEA==
From: Linus Walleij <linusw@kernel.org>
Subject: [PATCH v3 0/2] U8500 PL310 cache and no-GRUB workaround
Date: Thu, 24 Dec 2026 08:06:04 +0100
Message-Id: <20261224-stemmy-no-grub-workaround-v3-0-f72135b989f2@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NsQ6CMBCA4VdpbuYMPSxSJt/DOFQo2CituULVG
 N7dwKSLcf2H739BtOxshFq8gG1y0QUPtSgyAc3Z+N6ia6EWQDmVkuQO42iH4Yk+YM/TCe+BL4b
 D5FvcmqorZaHKUhnIBNzYdu6x2odjJuDs4hj4ua6SXOo/apIokTRpyrVpWjL7i2Vvr5vAPSxso
 k9K/6IIc6xUozulOq2K9oua5/kNigroTw4BAAA=
X-Change-ID: 20261217-stemmy-no-grub-workaround-4a8f6135665a
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Stefan Hansson <newbyte@postmarketos.org>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U8500 does not need the full GRUB workaround, but it needs to
lock down the PL310 cache.

This way we can keep L1 cache and MMU enabled.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
Changes in v3:
- Move PL310 handling out of the EFI loader into the ARMv7 helper
  cleanup_before_linux_no_outer_cache().
- Link to v2: https://patch.msgid.link/20261219-stemmy-no-grub-workaround-v2-0-85c9f55f953d@kernel.org

Changes in v2:
- Lock down the U8500 PL310 and flush the caches at ExitBootServices()
  to fix early Linux boot failures while keeping L1 and the MMU enabled.
- Link to v1: https://patch.msgid.link/20261217-stemmy-no-grub-workaround-v1-1-2929209acd2a@kernel.org

---
Linus Walleij (2):
      configs: stemmy: Disable the ARM32 GRUB workaround
      efi_loader: Lock down the PL310 on U8500 at ExitBootServices()

 arch/arm/cpu/armv7/cpu.c          | 15 +++++++++++++++
 arch/arm/include/asm/u-boot-arm.h |  1 +
 configs/stemmy_defconfig          |  1 +
 lib/efi_loader/efi_boottime.c     |  2 ++
 4 files changed, 19 insertions(+)
---
base-commit: d3f3074496c5b6756694b95a64d0e13317d515b8
change-id: 20261217-stemmy-no-grub-workaround-4a8f6135665a

Best regards,
--  
Linus Walleij <linusw@kernel.org>

