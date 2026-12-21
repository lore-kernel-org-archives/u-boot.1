Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83930606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Envc42D8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33DDF405C2;
	Mon, 21 Dec 2026 14:25:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cEcQEY7tsg-X; Mon, 21 Dec 2026 14:25:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6AD08405C4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797863110;
	b=aKAxMd3Oz3xMZlkJI7QOjKilMwNvaVdChMQ7+rfdDE6OTVx6Sd6RrcAwXP/nM3/YlolM
	 CW8avcWoeFhSbp0Dq9j4ziWQrSK4zf5alibFlyJzAN/9DN9Ukweda26O/sy6u76kRyQo+
	 wSZRBkuQuk30Dp5quBCDxmVjmADr/KOo/YZ8inP0SQmjxl4N8pz8Rh0pwuJgpYc/gurcA
	 SpVHteCfyS2l6U1Wc+opyoIGxekEvYMAgK6W3wd06biGkI4jNBFRvM9EcIRRehDfUqY/f
	 WAqhXA8J3tmsm2aF9R/g4/+Tw8mdfNQ04mFg7UGWPOHl2t9Fz2ZjL43TFy/s1mdZ+Yw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797863110;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=MOlDJt7pTt7LeqUQDN59mT/FqO8FO4NhAbQBfrIThRo=;
	b=LspIF1UMdWxYcN11ktW1MNzReePIHNsqKFViWr/eE8qTlfYnEf6wRWkVSaILrNxryVXK
	 4WLFve5sA0Bsd1QxQ+WMigBYIYjya0doZbW6D0l/H1DpZBwFIZ9Vwmo4huok5nbCuK2Xv
	 d9F9t/mH2LPE/KRZRiLY4fa8P8GwA8KVRA5G5G+TiFkOU38ON9pzZrjRTLyjiSgpOZkLu
	 5+G3JZ5/QGPdHZZwMkajfBHNe0UP+Er7z9QlBr2U8SCVSYYq5kZO+F9Pbfid16S9U2huh
	 5Q5n6tMmakutQaTGE751j9fl4XI/9HmdjudwANioLVjOEMRC/GyoVe3RrDWsiQGN5Kg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797863110;
	bh=MOlDJt7pTt7LeqUQDN59mT/FqO8FO4NhAbQBfrIThRo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Envc42D8OyPvFOs75ZZ4qTtzwQlLQ67vq9i7TLNa6rle5E58V4yJhNb51XTjp7QhO
	 9va3y86u/3+/FHiWpQMURnNucX8EswXRBRmjf6PRhcX8Vy6w96yV2iK/z5NDXqVcRo
	 5H6hPi1ZgHQCQ9p8HqmsvQYwXyG8MhWtE2QaXu0nitjNVL4nssJ0N3RRjnMJei87nB
	 /En40mbhBupRl0zBGxqZ1JGDdvBcwB54CHtljGZZzJSJdn8YXHmVx8r8CDl4rGM5d1
	 n/syzaUCRKnXi+joEInGnFvrGNz+68STpf51tb+qCDH/UtUOJbbXvy//oKM9334ste
	 dTGfM5vF6+Kew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6AD08405C4;
	Mon, 21 Dec 2026 14:25:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2916025C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:57:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0EE9F40120
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:57:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xD62Nu22M32X for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 11:57:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 57F9740119
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=wangyang25@otcaix.iscas.ac.cn; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp2.osuosl.org;
 spf=fail smtp.mailfrom=otcaix.iscas.ac.cn
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 57F9740119
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:57:38 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id DACFF8056B; Mon, 21 Dec 2026 12:57:36 +0100 (CET)
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 4A89581D6A
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 12:57:34 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=wangyang25@otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-03 (Coremail) with SMTP id rQCowACHE18dFClrRvqSAA--.1435S6;
 Mon, 21 Dec 2026 19:57:26 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: u-boot@lists.denx.de
Cc: rick@andestech.com, ycliang@andestech.com
Subject: [PATCH] riscv: efi: keep sp 16-byte aligned in crt0_riscv_efi.S
Date: Mon, 21 Dec 2026 19:57:26 +0800
Message-ID: <179785424636.688048.1523621675244199079@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowACHE18dFClrRvqSAA--.1435S6
X-Coremail-Antispam: 1UD129KBjvdXoWrZw4xGw45Xw1xKw1UWryDKFg_yoWfCrc_GF
 4fGa4DG3yxtan7Zr45Grs3Gr18ua9Yqas3Gr1UXr9rtay3XF48G3yI9Fn8Jr4rCr48urWf
 Jrn7X343GF1jkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbgkYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Xr0_Wr1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
 IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW8JVW5JwA2ocxC64kIII0Yj41l84x0
 c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2
 IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2
 jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
 IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv
 7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02
 Avz4vE14v_Gw4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
 x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r
 17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF
 7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
 W8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
 vjxUyHqcDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Mon, 21 Dec 2026 14:24:59 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,
	SPF_HELO_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In arch/riscv/lib/crt0_riscv_efi.S (lines 184 and 200), _start adjusts sp
by -(SIZE_LONG * 3) (-24 on RV64, -12 on RV32) before calling _relocate and
efi_main, violating the RISC-V psABI 16-byte stack alignment requirement.

Reserve SIZE_LONG * 4 bytes instead (-32 on RV64, -16 on RV32), leaving
SAVE_LONG/LOAD_LONG slots 0..2 unchanged.

Full U-Boot EFI build was not run locally.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/riscv/lib/crt0_riscv_efi.S b/arch/riscv/lib/crt0_riscv_efi.S
--- a/arch/riscv/lib/crt0_riscv_efi.S
+++ b/arch/riscv/lib/crt0_riscv_efi.S
@@ -181,7 +181,7 @@
 	.align		12
 	.globl		_start
 _start:
-	addi		sp, sp, -(SIZE_LONG * 3)
+	addi		sp, sp, -(SIZE_LONG * 4)
 	SAVE_LONG(a0, 0)
 	SAVE_LONG(a1, 1)
 	SAVE_LONG(ra, 2)
@@ -197,5 +197,5 @@
 
 	LOAD_LONG(ra, 2)
 
-0:	addi		sp, sp, (SIZE_LONG * 3)
+0:	addi		sp, sp, (SIZE_LONG * 4)
 	ret

