Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB42606A31A
	for <u-boot@archiver.kernel.org>; Sat, 26 Dec 2026 19:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p7zJrNIB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5h9kUgp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24B6940712;
	Sat, 26 Dec 2026 19:04:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EcCU80TfWBap; Sat, 26 Dec 2026 19:04:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3679E40564
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798311891;
	b=XQON4EhurYK7vx2qEf+UTwwEC8/ZHzFiEsWzX8pU9VTVauCQVB+J6TSLqkNPH8hFiFzS
	 Hsj90KnXt3fsSGik6NvHFeTz3sgeuxjXhgDttemW+nZ20GVvKhq5rGPrSdIg760TJpRbq
	 FaeMWf+bSdtdIAquoIjaNGV6LraqLCTamKY9VP6zsXQ5jWP669B3wvfeUmeVPaZ/55YBO
	 JobdBEznhJzyouC4Q3GvhtHQatl65u7Xu8mQyQNzSZ9e8T9TZkSj++6sKHpW3ZTYZaaBG
	 CO59R42HixVBLSE8TJRzE6PMX+qctB75UgLJ8LH/OoQ9my4O5l7GVks6/XLWY191n/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798311891;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Dr48qEPMFv8/mkzI24+lGw+/AqJpZS5K/TmrbodJ31Y=;
	b=HSAENxmmJRyTPBrWfToLZdHXbKksuYUe4kskQEyv9Slft+qjnW0/sp974GCzP1pgM4D5
	 9KKXnsLuy6CXpqlvRM2FLGkTfrZTyic/BXjWgTsnHHBssFbYOFuaez0QDGZ6XkYJ42GXg
	 PwbiBmvMOffyzKQ+K131QkPJTtA+qOJllxgcFsk6bGqnYq0OjUtKuRgvB/ZKGJhgw/piA
	 tJkt/0x9Fwf9zkOhNBhQ35E3LHROpfreRTFMrIoW1V5TgT4EEQl3IlDDfmErmlnqeBmbz
	 kJUbT003W7j0v9IECFgIEwh+tXlROiTfbupwNgqJTcONURGB0bU/A3wjweEgT1uxrGw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798311891;
	bh=Dr48qEPMFv8/mkzI24+lGw+/AqJpZS5K/TmrbodJ31Y=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=p7zJrNIBpPraIjSUZ3GG9JKSexSVwNioiNiAgnh2UtN/ObTvAKuQ+M0Zf5TnyMpCT
	 u5eDAG2lTJjRQ2avHfGPJiRS7Qex7MzySQ9BtI4CsDRSom4ZW1JZTESYxTnCOSrUfS
	 yBEldo2KAPclLRb317SQJ2AvzJHGVKcnl7r0vVrl0r9xn1EcQOV8K0cZrpAfS3EK40
	 7fjyydNpfe15llK1hgq0+XLzwb1g+gbrVDrHPB8kW9NLyvyHzBJZE5Gmur5pnGG0VE
	 euVVblkVuODdA3m1VF6m1XKtsVeTQr96VFJYVNFNe9ELpG1XLgSfflXMzlJOjWh8wK
	 l6pokPKsVqWNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3679E40564;
	Sat, 26 Dec 2026 19:04:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6C5FE43
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:04:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5DFBA40087
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:04:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vNBfwnqn2wfs for <u-boot@lists.u-boot-project.org>;
 Sat, 26 Dec 2026 19:04:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 440C9400D0
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=prasanth.padarthi10@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=G5h9kUgp
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 440C9400D0
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 19:04:47 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id E89138056B; Sat, 26 Dec 2026 20:04:45 +0100 (CET)
Received: from mail-dl1-x122c.google.com (mail-dl1-x122c.google.com
 [IPv6:2607:f8b0:4864:20::122c])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 8A9CE8056B
 for <u-boot@lists.denx.de>; Sat, 26 Dec 2026 20:04:38 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=prasanth.padarthi10@gmail.com
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so4938152c88.0
 for <u-boot@lists.denx.de>; Sat, 26 Dec 2026 11:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798311877; x=1798916677; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Dr48qEPMFv8/mkzI24+lGw+/AqJpZS5K/TmrbodJ31Y=;
 b=G5h9kUgpmpX8vZnyVYqluTOtOkDvkbom3a0IIP5OVzyhhsOBKJKPUSVtJZM7swHu/D
 siHLanf8WjveidP12ohdbbyPnjnZtGhDtulVEKxwg8JVf03W+QRHnwaRaL92VErWqAag
 0y0tUn40ya4ew6rgt2AvauwDeehFf0tT2b0JERL+Uvr4BCdYZ+9XawhDGX+hYTIxtJ3O
 T9opps98LDbZXlbpcqaNKUtQis+KFEDAbxxQzptL7b28cWFPzFnbYXhZUyV1craDJOXT
 NJTNOtEA1x1eLhS2bkNSDdFYFn8qHxXhyhALdz84JBkOuDefUUDhJ8nyt42JHSqL30MM
 7RdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798311877; x=1798916677;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Dr48qEPMFv8/mkzI24+lGw+/AqJpZS5K/TmrbodJ31Y=;
 b=MfvwPIe6/QqGjkccPH8AgeFO9m/nbMDmhl0Zk5QLOB1coVB5N5u4y2HU7zrxDYb5Qx
 /lHQDVdaltmCo8IEkuECp4OgUePopBVUkqLSI6Wv8i+1GFPr34brRTz/Kp/RolLeTNNV
 kxMKOOglx0BzacxzbSme3QpVxdWRgvzf4VYaIJDWnhw3DrfhGWE2bx2/OL/HtQqpH3Qx
 gWpXk1mVUhF6UuaYtS2i7GQXMRQCxciWl+3CeGDBSK+5ZF4lV1W1YfZ8arjOC0Jneo4d
 enhvwuSNqnLFkPAqFfAwUjIvOV7+P0Ug2l4G3Chhxoo3st4td6/sNUKwhhI8+fYuaD1V
 t9cQ==
X-Gm-Message-State: AB4q+uFFxmV9yeqEKsUbs4nx0ZKzt/w/XIUlLvpVSmvr3qZjSXgQGAnD
 IW5l1WzLPkQcCmro8LCUSierPOD5d81WKWySRBduFYm4xdM5zpR+U2RlwUDC9Q==
X-Gm-Gg: AZFdTZdBhTz+VVilngoEcuHSJdhXWYmoGop6nNgLL9mP7muaypABd64whekIN37Gcw5
 VM6zgsKyw4UDOHbsMyCJDhkqoUqo6VwG5PPTcoVT5um6TLpoGw82/L+7x/HE1nrG2PA2b4WQqpv
 xoKvsD3KiL0AsvThWdT+RQgdxKcZ0YA1mMc5LF2hWSFBi3qVgXmZ+MT8bpFDDRSeRG/ml6WUPyz
 say9+DwnzSBxLpfBitBLN3hbglGquD0TYIG9bsclMT2Xgg1Pl57rZDIWWwIpdUybb/8Eu5h7+kL
 VNi7sKqdTkOsQNikMXFCJTJxM++OI10CV+WvluVfJic2TLfHwvz1DbTu4sAQAh4Vqr4jCFGkE8E
 zVG+vbLX+kgDr2TQjBHALMkquYbKZpQyJCdLheY3PBhCa0QQXmXtYrGHQogHiLA5/u+XQG2Px5O
 EJ3pIkJNLpWq05+RDaATc+jqFVhXlwV1ZSRDGS/IsJDULJHUZaQl3eanuYzaV+hEN1n+JHrsfOr
 9+0C9MsQzBoI8DpsKIcm6HwYIKTOmx1EtgIaCqHudKBk+wbQx5Wpu6wkLJMqBzD9N59weUkgZEE
 +tz2LOM7KZGJ90T7zS1OUyCIK9+RrJZqBBVJI2suQxC1nbZXP9L2jlrfy67fAoLGbQ==
X-Received: by 2002:a05:7022:b1a2:20b0:1c9:88ba:1d3f with SMTP id
 a92af1059eb24-1c9b7db111cmr13934305c88.22.1798311876506; 
 Sat, 26 Dec 2026 11:04:36 -0800 (PST)
Received: from debian.prasanth ([103.177.82.98])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c160189a4csm67367006c88.13.2026.12.26.11.04.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 11:04:36 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: u-boot@lists.denx.de
Cc: trini@konsulko.com, ilias.apalodimas@linaro.org, ryan_chen@aspeedtech.com,
 chiawei_wang@aspeedtech.com, BMC-SW@aspeedtech.com, joel@jms.id.au,
 Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH 0/4] ast2600: spl: OP-TEE handoff and TZDRAM protection
Date: Sun, 27 Dec 2026 00:33:16 +0530
Message-ID: <20261226190320.179319-1-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series hardens the ASPEED AST2600 SPL boot path for OP-TEE:

1. Return FDT load errors for non-U-Boot loadables in spl_load_simple_fit()
   instead of ignoring them and updating spl_image->fdt_addr unconditionally.
2. Ensure the secondary CPU mailbox store completes before SEV in
   lowlevel_init.S.
3. Release the secondary CPU into OP-TEE instead of jumping straight to the
   normal-world entry address.
4. Protect the OP-TEE DRAM region in the AHBC before SPL loads the OP-TEE
   image.

Configuration note:
Booting an OP-TEE FIT image requires `# CONFIG_SPL_FIT_IMAGE_TINY is not set`.
When CONFIG_SPL_FIT_IMAGE_TINY=y, spl_fit_image_get_os() maps os = "tee" to
IH_OS_INVALID, so SPL enters OP-TEE via the generic jump path (blx r3) with
a return address inside SPL in lr and r2 = 0 instead of the OP-TEE entry
convention (normal-world entry in lr, DTB in r2).

Hardware validation:
Tested end-to-end on physical ASRock Rack B650D4U (AST2600-A3, W25Q512JV SPI
NOR) booting signed SPL FIT -> OP-TEE 4.11.0-378-g28855d4a4 -> U-Boot
2026.04-b650d4u -> Linux 7.4.0:
- SPL verified FIT signature (sha256,rsa2048:dev+ OK) and all images.
- Non-secure U-Boot register readbacks:
    0x1e600204: 30010000 (region 1 lock BIT(16), AHBC200 master lock BIT(28),
                          AHBC208 reset lock BIT(29))
    0x1e600300: 99c00001 9abff000 00000020 (16 MiB at 0x99c00000-0x9abfffff,
                                            CPU-only, enabled)
- Negative test from Non-secure U-Boot proper:
    mw.l 0x1e600208 0x2 -> ignored (0x1e600208 stayed 00000000,
                                    0x1e600204 stayed 30010000)
- Linux 7.4.0 preserved optee@99c00000 (16384 KiB nomap), brought up secondary
  CPU 1 through OP-TEE (SMP: Total of 2 processors activated), and probed
  optee: initialized driver with dynamic shared memory enabled.

Prasanth Kumar Padarthi (4):
  spl: fit: do not ignore FDT load errors for loadables
  ast2600: lowlevel_init: complete the mailbox store before SEV
  ast2600: spl: release the secondary CPU into OP-TEE
  ast2600: spl: protect the OP-TEE DRAM before loading the image

 arch/arm/mach-aspeed/ast2600/Kconfig         | 17 ++++++
 arch/arm/mach-aspeed/ast2600/lowlevel_init.S | 16 ++++++
 arch/arm/mach-aspeed/ast2600/spl.c           | 58 +++++++++++++++++++-
 common/spl/spl_fit.c                         |  5 +-
 4 files changed, 94 insertions(+), 2 deletions(-)

-- 
2.47.3

