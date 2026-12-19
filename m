Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A92606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yQ83po7S;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nlZDgSLv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 133794120A;
	Sat, 19 Dec 2026 09:44:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZGlL_3piXDhZ; Sat, 19 Dec 2026 09:44:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 38614411E1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673456;
	b=f9HonP8X1Iv5vWhvZVgCh69qWnglM/aDKa1Ccv4xH9P5AzV1AsSVKI5zl9KFzbECpMKc
	 NBW0ZkRGn56pdrYcCBcZcXYPndTRgWZzSxD82D5Qr5pxii9xRgxWrJbZYPXBlBbbRWH+B
	 HAN8KG/wc9e4CQN67/OThRIfXbZacAN6fvsu3NCQuBU6pljvgu0mZz+ctCqdM6SZ317l2
	 BKxBK2eXPpRfX+SH8kb6lOSubFOHtpx01l7zcWjtyRNrrfXQ19H8O/NQKVV4ZPXAlCVZC
	 FPHPhaO2MK8er09zWhnYWP9t7CMrFIw/zaJsvaFYkZxtepH2CkWwTxX8//7lmkthbFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673456;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0QB+qr323oGY/D9OMe6zQo2e9uixSIPiQJcgtsu3ntc=;
	b=oMUzETB8/MKjgt4eTELq/qKzz4snhBkx9PebOm7gtfq8TIaww7yMtvA0jAbEL3rAX69V
	 DMSKow70UrrhrsxaltT0fUt7X0X9sm9q1/89j/qkwmlKoBeDrnaO6DcsblBKDaLfUghOE
	 OpL4AzWRHKXiLZybl5pSx4lMGR5r7TtRpaa5hIXY1VCFaYxT0gzIsBuYRdMBoIhOvIucW
	 xw4HnmrJ76cTcd6bPy0znMdWYH1v5ATuQgu1In1cDaBtTVqOCBATgGp+HAUjz2ZBj5E1h
	 zQzsbArmko0kzVV75mJRoh84QsVpJrkIVm3jXlv5Eqa/XjprX3UZbTtBSeKfzJmFBnQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673456;
	bh=0QB+qr323oGY/D9OMe6zQo2e9uixSIPiQJcgtsu3ntc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yQ83po7SkKOB3tRSq7iKaX/pBdTH95J4KD5rSMJQtFgXyrX5WlV7J6vcTn7R6xbPn
	 XcKKiG3f22ihprNd4b6x3TBWtiQz3MhPIYP9goBWGpMvtBfFZpOPFbzimrSdwiWLCW
	 vm0Bj0r3FnIPV/6X3NgUzFZltbCXQ0eKP/dxoHyGaR011rtWzpZXCvCJn7l257MfJ8
	 FWyGYIFnSNs1PfX1PAsOM670s+6K50zxXUhmCBggkwafya0GVxlR8XNZ7Cz39+2MHE
	 /IXTO1fUzdADOCQ1vn7XAjfCwolQKcskNl9sCnQmDG2/LuWwvru5bBUsjKkN7/Guwo
	 6W8RcVTmX+sfg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 38614411E1;
	Sat, 19 Dec 2026 09:44:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B34BE4E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A228340087
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YQctG7am2QfA for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:44:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C02EC40063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=nlZDgSLv
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C02EC40063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:12 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4ed8035ab61so974398f8f.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673451; x=1798278251;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0QB+qr323oGY/D9OMe6zQo2e9uixSIPiQJcgtsu3ntc=;
 b=nlZDgSLvGb7ACBq/BJg6ZF+APoWp+rMf9+ns532tsB4OciQz8ylVsabz+BGaC69mgs
 fQuftwZGcKgzTEag+2zBlKbPaZNg/DzsK7yHNkWjvumpQMpk+QrDaELxRIaXup1+o8b1
 65Pw7ZZ1u3dbtNEETdRR7VoNoFzkPbL5ZU5f9pEX+nlHsnboFpqRlDIhBaStQ0iNj9qP
 iRvuofd/civ3LbMumuA5HvzDbz6dK3Bx7LND0s5xWxSZng5Pbk/t6Q18cGfmMKtfU+MZ
 UWk1O8yeCo4AIfAVbEGHAgI9RM3tTnrmezZI9+BdYWEKdjvkfctMYyq0XcNXC+wzHT9W
 EGFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673451; x=1798278251;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0QB+qr323oGY/D9OMe6zQo2e9uixSIPiQJcgtsu3ntc=;
 b=c75uIMX/Jg2OaaU0nqBoTk5tAdGNG59I03k7QmOkmAoMZD7pmY35ZBtMcffXC+wx0o
 TZLL7vjgd6RJfqO1Ip0YPhjlMSILeqyJs0MggCZM+/hRVF6bc+qUAG7nGF2jULEEzMhe
 VWZA5i+w/x7+Jzv0y8K91nlxXWBnhJC7SePjYqEgRIwW9BQIfMHdgpBesErVGSOmTzFP
 k7/MIJv8tajYr7GjENnKc7jz2E2hGdneDt3bvlABdCzqyD77cFtqdcc/2RhVvzat5OW7
 zNOL1WzwhhhqPBCuIGEJ1R0wstauav1DIoNfx6S9dqYeHgGyvzP+aEOK/+VCDsguq9M/
 u3Qw==
X-Forwarded-Encrypted: i=1;
 AL+hErFw2tNBbVJfOibmLvglTbqPDHm5UhOAkNKLW5seVPYve+5VtEkD/e6qGLVThmra5LIb3tpFego=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHyh2T8VQMq2E8ji3wmjUGlZYpOX0JS4UpOUWmCrCHlAzFqq4LM
 xyCxICGBvIZ2aE35W4BdafkAUsDM3WfJg+TxMzw2A+Wd4PN3BoK+3L+C73lrqzl1/Ow=
X-Gm-Gg: AZFdTZcR7hvVzAbtnC1Xr82HHlXVv9btVswHjuAAjPvNBr8WLX+W98i8PegJjKBlfFZ
 l1heRYH88cmAHGuvhrIp5qUA2stDCvUJBizsYLIyr0v+P+JUwi5kBe3AsKgH74dGIZ5AZg+czJJ
 z8vd7G46UlS0D6+7ni4eXXpJgUBIzG7lK3soofcU+17992AbCZ9QuQvErX1PngJIL5LtX5Z0AwX
 rw5QH+QGM88gnn0XbFH5l3XO5nfpfNTvwQbO5xl3C7YXov5Re3YDrXpFLRJA3MSQ6FXTktELAxz
 Sbtzkg2e2Z8wIbAENZ1NJBXHuMMk/+guX24I1AEG27Nm3M2LUiXtWN2JDXNA60J1ogo/eD/Kf4z
 ZP2k3WTGPM7PzauJMDASBGLouIPnpznczOyxuLeN0LANOGY0FS+fZvjuM7lyBsNeNnD1TPqo5pB
 DTLfPvhOknl0jNzeQRJGGba0vmfuj/a7aOjmKxwz7Lwmw6pgm7LYqeWb/rmW4G5VV2N8R1zkG0j
 CHYZ1jNvdVvmtzxRk9Vls5mx53mdH6z8I+PHncnnRW9DOP988gjVMHEgubKkCUvuufzrE0x32ud
 DSfsFiKkSM6XtKyPCyiERqgO+xKm7StSqwHk5VEIIqmN9HOstu9wXHvNqlBJA0qWESCzL9iYJd4
 fNFqI9Y5R1VGK+1OYsstp4+cI5iqFU/xEZTntZpoGN0ot8KeqrpEYutdUeV6ZKLBMpafpqNlkcK
 HTlWtd1yLIByAZN0a5qrlua/2gV1qykHkpye4ojCvsRhBzfGa539PxzmgjUvW72o5NMJb1ci6z1
 MiTGM6MC5z+goinvIAASOkVyazHKdlUKz5pDzFp4m9RqsFSW5u5etCwkOZ8j0EdJbR/o0hl5XIO
 bX80mDnT/iagtk7CEEhsmsI15OV/T37tBtrYeCWR4vDuhRPXGpJDsSculOnMUpEzF+1ArlPu9aU
 bSbRowdxGavTF07YW0ccUHlI8sDSOtqSerhTJ/wyfU7ai5IC8tNKVVxI8BwsZbOLZjNovxsbD2I
 QBvCQq6Jcxmgn0a3e9Rgkw/+a8QFyxVm4=
X-Received: by 2002:adf:f4c5:0:b0:4ec:bb29:e35 with SMTP id
 ffacd0b85a97d-4eee1321b86mr1659883f8f.7.1797673450691; 
 Sat, 19 Dec 2026 01:44:10 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.44.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:44:10 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 21/22] efi_loader: Remove the relocations of the EFI runtime
Date: Sat, 19 Dec 2026 11:41:06 +0200
Message-ID: <20261219094219.1582403-22-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Code in the EFI runtime is position independent, but statically
initialized pointers still need relocation entries. They are kept in a
separate .efi_runtime_rel section, which we apply twice. Once after
U-Boot has been relocated and once more if the OS calls
SetVirtualAddressMap().

SetVirtualAddressMap is generally problematic, since its requires
relocating data and text to the virtual offset the OS has choosen
and assumes pages are RWX. This make adding proper memory permissions
to runtime services weird, since we have to set them properly when
we initialize the EFI subsystem and reset them during
ExitBootServices.

However, only three initializers produce these relative relocations in
the final biary:
- the statically initialized function pointers of the runtime services
  table
- the fw_vendor and runtime pointers of the system table
- the efi_events list head

Set them from code instead once U-Boot has been relocated instead
both from board_r. The services table is already adjusted for
SetVirtualAddressMap() by efi_relocate_runtime_table() so add the two
system table pointers there.

With no relocations left in the runtime, remove efi_runtime_relocate(),
the .efi_runtime_rel sections and their start and stop symbols. The code
that comes out of the partial link of efi_rt.o is pc-relative so we
can seamlessly support SetVirtualAddressMap and preserve the memory
permissions.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 arch/arm/config.mk                    |   2 +-
 arch/arm/cpu/armv8/u-boot.lds         |   6 -
 arch/arm/cpu/u-boot.lds               |   6 -
 arch/arm/mach-renesas/u-boot-rsip.lds |   6 -
 arch/arm/mach-zynq/u-boot.lds         |   6 -
 arch/riscv/cpu/u-boot.lds             |   6 -
 arch/sandbox/config.mk                |   4 +-
 arch/sandbox/cpu/u-boot.lds           |   7 -
 arch/x86/cpu/u-boot-64.lds            |  14 --
 arch/x86/cpu/u-boot.lds               |  14 --
 arch/x86/lib/sections.c               |   4 -
 common/board_r.c                      |   5 +-
 doc/api/efi.rst                       |   6 +
 include/asm-generic/sections.h        |   1 -
 include/efi_loader.h                  |   6 +-
 include/efi_runtime.h                 |  18 +--
 lib/efi_loader/efi_boottime.c         |  14 ++
 lib/efi_loader/efi_runtime.c          | 203 ++++++--------------------
 lib/efi_loader/runtime/efi_boottime.c |  10 +-
 lib/efi_loader/runtime/efi_runtime.c  |  27 +---
 20 files changed, 93 insertions(+), 272 deletions(-)

diff --git a/arch/arm/config.mk b/arch/arm/config.mk
index bce9a31e966b..1ddaf7ff9682 100644
--- a/arch/arm/config.mk
+++ b/arch/arm/config.mk
@@ -166,7 +166,7 @@ endif
 OBJCOPYFLAGS += -j .dtb.init.rodata
 
 ifdef CONFIG_EFI_LOADER
-OBJCOPYFLAGS += -j .efi_runtime -j .efi_runtime_rel
+OBJCOPYFLAGS += -j .efi_runtime
 endif
 
 ifdef CONFIG_MACH_IMX
diff --git a/arch/arm/cpu/armv8/u-boot.lds b/arch/arm/cpu/armv8/u-boot.lds
index cbc1996696df..d610045ea646 100644
--- a/arch/arm/cpu/armv8/u-boot.lds
+++ b/arch/arm/cpu/armv8/u-boot.lds
@@ -107,12 +107,6 @@ SECTIONS
 		LONG(0x1d1071c);	/* Must output something to reset LMA */
 	}
 #endif
-	.efi_runtime_rel : {
-                __efi_runtime_rel_start = .;
-		*(.rel*.efi_rt*)
-                __efi_runtime_rel_stop = .;
-	}
-
 #ifdef CONFIG_MMU_PGPROT
 	.rodata ALIGN(CONSTANT(COMMONPAGESIZE)): {
 #else
diff --git a/arch/arm/cpu/u-boot.lds b/arch/arm/cpu/u-boot.lds
index 6435f8a53552..3157ba04088c 100644
--- a/arch/arm/cpu/u-boot.lds
+++ b/arch/arm/cpu/u-boot.lds
@@ -147,12 +147,6 @@ SECTIONS
 		KEEP(*(SORT(__u_boot_list*)));
 	}
 
-	.efi_runtime_rel : {
-		__efi_runtime_rel_start = .;
-		*(.rel*.efi_rt*)
-		__efi_runtime_rel_stop = .;
-	}
-
 	. = ALIGN(8);
 	__image_copy_end = .;
 
diff --git a/arch/arm/mach-renesas/u-boot-rsip.lds b/arch/arm/mach-renesas/u-boot-rsip.lds
index e97500761938..64f7cea34d79 100644
--- a/arch/arm/mach-renesas/u-boot-rsip.lds
+++ b/arch/arm/mach-renesas/u-boot-rsip.lds
@@ -149,12 +149,6 @@ SECTIONS
 		KEEP(*(SORT(__u_boot_list*)));
 	}
 
-	.efi_runtime_rel : {
-		__efi_runtime_rel_start = .;
-		*(.rel*.efi_rt*)
-		__efi_runtime_rel_stop = .;
-	}
-
 	. = ALIGN(8);
 	__image_copy_end = .;
 
diff --git a/arch/arm/mach-zynq/u-boot.lds b/arch/arm/mach-zynq/u-boot.lds
index 50525f155f99..0dca19ee10a5 100644
--- a/arch/arm/mach-zynq/u-boot.lds
+++ b/arch/arm/mach-zynq/u-boot.lds
@@ -53,12 +53,6 @@ SECTIONS
 		KEEP(*(SORT(__u_boot_list*)));
 	}
 
-	.efi_runtime_rel : {
-		__efi_runtime_rel_start = .;
-		*(.rel*.efi_rt*)
-		__efi_runtime_rel_stop = .;
-	}
-
 	. = ALIGN(8);
 	__image_copy_end = .;
 
diff --git a/arch/riscv/cpu/u-boot.lds b/arch/riscv/cpu/u-boot.lds
index cdad5c609758..1c59feabd558 100644
--- a/arch/riscv/cpu/u-boot.lds
+++ b/arch/riscv/cpu/u-boot.lds
@@ -52,12 +52,6 @@ SECTIONS
 
 	. = ALIGN(8);
 
-	.efi_runtime_rel : {
-		__efi_runtime_rel_start = .;
-		*(.rel*.efi_rt*)
-		__efi_runtime_rel_stop = .;
-	}
-
 	__image_copy_end = .;
 
 	/DISCARD/ : { *(.rela.plt*) }
diff --git a/arch/sandbox/config.mk b/arch/sandbox/config.mk
index 275661a1f3a1..6253f843a9b1 100644
--- a/arch/sandbox/config.mk
+++ b/arch/sandbox/config.mk
@@ -59,13 +59,13 @@ EFI_LDS := ${SRCDIR}/../../../arch/arm/lib/elf_aarch64_efi.lds
 OBJCOPYFLAGS += -j .text -j .secure_text -j .secure_data -j .rodata -j .data \
 		-j __u_boot_list -j .rela.dyn -j .got -j .got.plt \
 		-j .binman_sym_table -j .text_rest \
-		-j .efi_runtime -j .efi_runtime_rel
+		-j .efi_runtime
 else ifeq ($(HOST_ARCH),$(HOST_ARCH_ARM))
 EFI_LDS := ${SRCDIR}/../../../arch/arm/lib/elf_arm_efi.lds
 OBJCOPYFLAGS += -j .text -j .secure_text -j .secure_data -j .rodata -j .hash \
 		-j .data -j .got -j .got.plt -j __u_boot_list -j .rel.dyn \
 		-j .binman_sym_table -j .text_rest \
-		-j .efi_runtime -j .efi_runtime_rel
+		-j .efi_runtime
 else ifeq ($(HOST_ARCH),$(HOST_ARCH_RISCV32))
 EFI_LDS := ${SRCDIR}/../../../arch/riscv/lib/elf_riscv32_efi.lds
 else ifeq ($(HOST_ARCH),$(HOST_ARCH_RISCV64))
diff --git a/arch/sandbox/cpu/u-boot.lds b/arch/sandbox/cpu/u-boot.lds
index 6ee8095b6cbb..4cd0a788ad3b 100644
--- a/arch/sandbox/cpu/u-boot.lds
+++ b/arch/sandbox/cpu/u-boot.lds
@@ -26,13 +26,6 @@ SECTIONS
                 __efi_runtime_stop = .;
 	}
 
-	efi_runtime_rel : {
-                __efi_runtime_rel_start = .;
-		*(.relefi_runtime_text)
-		*(.relefi_runtime_data)
-                __efi_runtime_rel_stop = .;
-	}
-
 	.dynsym :
 	{
 		__dyn_sym_start = .;
diff --git a/arch/x86/cpu/u-boot-64.lds b/arch/x86/cpu/u-boot-64.lds
index 27c7e229f44c..4dc3d013bafe 100644
--- a/arch/x86/cpu/u-boot-64.lds
+++ b/arch/x86/cpu/u-boot-64.lds
@@ -57,20 +57,6 @@ SECTIONS
 	. = ALIGN(4);
 	.got : { *(.got*) }
 
-	.efi_runtime_rel_start :
-	{
-		*(.__efi_runtime_rel_start)
-	}
-
-	.efi_runtime_rel : {
-		*(.rel*.efi_rt*)
-	}
-
-	.efi_runtime_rel_stop :
-	{
-		*(.__efi_runtime_rel_stop)
-	}
-
 	. = ALIGN(4);
 	__data_end = .;
 	__init_end = .;
diff --git a/arch/x86/cpu/u-boot.lds b/arch/x86/cpu/u-boot.lds
index cf818c4df51d..56bbf48b7fb7 100644
--- a/arch/x86/cpu/u-boot.lds
+++ b/arch/x86/cpu/u-boot.lds
@@ -57,20 +57,6 @@ SECTIONS
 
 	. = ALIGN(4);
 
-	.efi_runtime_rel_start :
-	{
-		*(.__efi_runtime_rel_start)
-	}
-
-	.efi_runtime_rel : {
-		*(.rel*.efi_rt*)
-	}
-
-	.efi_runtime_rel_stop :
-	{
-		*(.__efi_runtime_rel_stop)
-	}
-
 	. = ALIGN(4);
 
 	__data_end = .;
diff --git a/arch/x86/lib/sections.c b/arch/x86/lib/sections.c
index 375029ead093..3ea68a53bc30 100644
--- a/arch/x86/lib/sections.c
+++ b/arch/x86/lib/sections.c
@@ -6,7 +6,3 @@
 
 char __efi_runtime_start[0] __section(".__efi_runtime_start");
 char __efi_runtime_stop[0] __section(".__efi_runtime_stop");
-char __efi_runtime_rel_start[0]
-		__section(".__efi_runtime_rel_start");
-char __efi_runtime_rel_stop[0]
-		__section(".__efi_runtime_rel_stop");
diff --git a/common/board_r.c b/common/board_r.c
index a397e20959de..0f08a9c9bd0f 100644
--- a/common/board_r.c
+++ b/common/board_r.c
@@ -167,8 +167,9 @@ static int initr_reloc_global_data(void)
 	 */
 	efi_save_gd();
 
-	if (!(gd->flags & GD_FLG_SKIP_RELOC))
-		efi_runtime_relocate(gd->relocaddr, NULL);
+	/* The EFI runtime has no relocations, set its pointers from code */
+	efi_boottime_init();
+	efi_runtime_init();
 
 #endif
 	/*
diff --git a/doc/api/efi.rst b/doc/api/efi.rst
index b57d1e754294..ee1670d6eb81 100644
--- a/doc/api/efi.rst
+++ b/doc/api/efi.rst
@@ -96,6 +96,12 @@ that directory must not call into U-Boot proper; helpers that both need, such
 as crc32(), are built a second time from the same source for the runtime and
 made local to the runtime object.
 
+SetVirtualAddressMap() moves the runtime without applying relocation entries.
+Code finds its data PC-relative, but no pointer in the runtime may be
+initialized statically: efi_boottime_init() and efi_runtime_init() set them
+after U-Boot has been relocated and efi_relocate_runtime_table() adjusts them
+for the virtual mapping.
+
 .. kernel-doc:: lib/efi_loader/efi_runtime.c
    :internal:
 .. kernel-doc:: lib/efi_loader/runtime/efi_runtime.c
diff --git a/include/asm-generic/sections.h b/include/asm-generic/sections.h
index 48bd4fa86043..2f03322c7a75 100644
--- a/include/asm-generic/sections.h
+++ b/include/asm-generic/sections.h
@@ -38,7 +38,6 @@ extern char __priv_data_start[], __priv_data_end[];
 /* Start and end of .ctors section - used for constructor calls. */
 extern char __ctors_start[], __ctors_end[];
 
-extern char __efi_runtime_rel_start[], __efi_runtime_rel_stop[];
 extern char __efi_runtime_start[], __efi_runtime_stop[];
 
 /* function descriptor handling (if any).  Override
diff --git a/include/efi_loader.h b/include/efi_loader.h
index 541798f64f91..f241fbdb715d 100644
--- a/include/efi_loader.h
+++ b/include/efi_loader.h
@@ -687,8 +687,10 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 			 struct efi_loaded_image *loaded_image_info);
 /* Called once to store the pristine gd pointer */
 void efi_save_gd(void);
-/* Call this to relocate the runtime section to an address space */
-void efi_runtime_relocate(ulong offset, struct efi_mem_desc *map);
+/* Initialize the system table and the event list after relocation */
+void efi_boottime_init(void);
+/* Initialize the pointers of the EFI runtime after relocation */
+void efi_runtime_init(void);
 /* Call this to get image parameters */
 void efi_get_image_parameters(void **img_addr, size_t *img_size);
 /* Add a new object to the object list. */
diff --git a/include/efi_runtime.h b/include/efi_runtime.h
index 2cc8d5a2f2f5..b795e09e6448 100644
--- a/include/efi_runtime.h
+++ b/include/efi_runtime.h
@@ -6,8 +6,7 @@
  * lib/efi_loader/runtime. That directory is partially linked into a single
  * object whose sections are prefixed with .efi_rt and which the linker
  * scripts place in the EFI runtime region. This header declares the symbols
- * defined there that are also used by boot time code, and the boot time
- * symbols the runtime services table points to until ExitBootServices().
+ * defined there that are also used by boot time code.
  */
 
 #ifndef _EFI_RUNTIME_H
@@ -38,19 +37,10 @@ efi_status_t EFIAPI efi_set_virtual_address_map_runtime(
 			struct efi_mem_desc *virtmap);
 efi_status_t EFIAPI efi_convert_pointer_runtime(efi_uintn_t debug_disposition,
 						void **address);
+efi_status_t EFIAPI efi_unimplemented(void);
 
-/* Defined in lib/efi_loader/efi_runtime.c, used until ExitBootServices() */
-void EFIAPI efi_reset_system_boottime(enum efi_reset_type reset_type,
-				      efi_status_t reset_status,
-				      unsigned long data_size,
-				      void *reset_data);
-efi_status_t EFIAPI efi_get_time_boottime(struct efi_time *time,
-					  struct efi_time_cap *capabilities);
-efi_status_t EFIAPI efi_set_time_boottime(struct efi_time *time);
-efi_status_t EFIAPI efi_set_virtual_address_map(efi_uintn_t memory_map_size,
-						efi_uintn_t descriptor_size,
-						uint32_t descriptor_version,
-						struct efi_mem_desc *virtmap);
+/* Defined in lib/efi_loader/runtime/efi_boottime.c */
+extern u16 efi_firmware_vendor[];
 
 /* Defined in lib/efi_loader/runtime/efi_debug_support.c */
 extern struct efi_system_table_pointer *systab_pointer;
diff --git a/lib/efi_loader/efi_boottime.c b/lib/efi_loader/efi_boottime.c
index 95ad66d00985..f26fbaaba6f4 100644
--- a/lib/efi_loader/efi_boottime.c
+++ b/lib/efi_loader/efi_boottime.c
@@ -13,6 +13,7 @@
 #include <dm/root.h>
 #include <efi_device_path.h>
 #include <efi_loader.h>
+#include <efi_runtime.h>
 #include <irq_func.h>
 #include <log.h>
 #include <malloc.h>
@@ -4030,3 +4031,16 @@ efi_status_t efi_initialize_system_table(void)
 
 	return ret;
 }
+
+/**
+ * efi_boottime_init() - initialize the pointers of the system table
+ *
+ * The EFI runtime contains no statically initialized pointers, see
+ * efi_runtime_init(). Called once U-Boot has been relocated.
+ */
+void efi_boottime_init(void)
+{
+	INIT_LIST_HEAD(&efi_events);
+	systab.fw_vendor = efi_firmware_vendor;
+	systab.runtime = &efi_runtime_services;
+}
diff --git a/lib/efi_loader/efi_runtime.c b/lib/efi_loader/efi_runtime.c
index b2cb1d16c9c4..4a3eeded5704 100644
--- a/lib/efi_loader/efi_runtime.c
+++ b/lib/efi_loader/efi_runtime.c
@@ -10,7 +10,6 @@
 #include <command.h>
 #include <cpu_func.h>
 #include <dm.h>
-#include <elf.h>
 #include <efi_loader.h>
 #include <efi_runtime.h>
 #include <efi_variable.h>
@@ -38,60 +37,6 @@ struct efi_runtime_mmio_list {
 /* This list contains all runtime available mmio regions */
 static LIST_HEAD(efi_runtime_mmio);
 
-/*
- * TODO(sjg@chromium.org): These defines and structures should come from the ELF
- * header for each architecture (or a generic header) rather than being repeated
- * here.
- */
-#if defined(__aarch64__)
-#define R_RELATIVE	R_AARCH64_RELATIVE
-#define R_MASK		0xffffffffULL
-#define IS_RELA		1
-#elif defined(__arm__)
-#define R_RELATIVE	R_ARM_RELATIVE
-#define R_MASK		0xffULL
-#elif defined(__i386__)
-#define R_RELATIVE	R_386_RELATIVE
-#define R_MASK		0xffULL
-#elif defined(__x86_64__)
-#define R_RELATIVE	R_X86_64_RELATIVE
-#define R_MASK		0xffffffffULL
-#define IS_RELA		1
-#elif defined(__riscv)
-#define R_RELATIVE	R_RISCV_RELATIVE
-#define R_MASK		0xffULL
-#define IS_RELA		1
-
-struct dyn_sym {
-	ulong foo1;
-	ulong addr;
-	u32 foo2;
-	u32 foo3;
-};
-#if (__riscv_xlen == 32)
-#define R_ABSOLUTE	R_RISCV_32
-#define SYM_INDEX	8
-#elif (__riscv_xlen == 64)
-#define R_ABSOLUTE	R_RISCV_64
-#define SYM_INDEX	32
-#else
-#error unknown riscv target
-#endif
-#else
-#error Need to add relocation awareness
-#endif
-
-struct elf_rel {
-	ulong *offset;
-	ulong info;
-};
-
-struct elf_rela {
-	ulong *offset;
-	ulong info;
-	long addend;
-};
-
 /*
  * EFI runtime code lives in two stages. In the first stage, U-Boot and an EFI
  * payload are running concurrently at the same time. In this mode, we can
@@ -197,7 +142,7 @@ efi_status_t efi_init_runtime_supported(void)
  * @data_size:		size of reset_data
  * @reset_data:		information about the reset
  */
-void EFIAPI efi_reset_system_boottime(
+static void EFIAPI efi_reset_system_boottime(
 			enum efi_reset_type reset_type,
 			efi_status_t reset_status,
 			unsigned long data_size, void *reset_data)
@@ -245,7 +190,7 @@ void EFIAPI efi_reset_system_boottime(
  * @capabilities:	pointer to structure to receive RTC properties
  * Returns:		status code
  */
-efi_status_t EFIAPI efi_get_time_boottime(
+static efi_status_t EFIAPI efi_get_time_boottime(
 			struct efi_time *time,
 			struct efi_time_cap *capabilities)
 {
@@ -336,7 +281,7 @@ static int efi_validate_time(struct efi_time *time)
  * @time:		pointer to structure to with current time
  * Returns:		status code
  */
-efi_status_t EFIAPI efi_set_time_boottime(struct efi_time *time)
+static efi_status_t EFIAPI efi_set_time_boottime(struct efi_time *time)
 {
 #ifdef CONFIG_EFI_SET_TIME
 	efi_status_t ret = EFI_SUCCESS;
@@ -396,21 +341,6 @@ efi_status_t __weak efi_reset_system_init(void)
 	return EFI_SUCCESS;
 }
 
-/**
- * efi_is_runtime_service_pointer() - check if pointer points to runtime table
- *
- * @p:		pointer to check
- * Return:	true if the pointer points to a service function pointer in the
- *		runtime table
- */
-static bool efi_is_runtime_service_pointer(void *p)
-{
-	return (p >= (void *)&efi_runtime_services.get_time &&
-		p <= (void *)&efi_runtime_services.query_variable_info) ||
-	       p == (void *)&efi_events.prev ||
-	       p == (void *)&efi_events.next;
-}
-
 /**
  * efi_runtime_detach() - detach unimplemented runtime functions
  */
@@ -431,6 +361,15 @@ void efi_runtime_detach(void)
 	efi_update_table_header_crc32(&efi_runtime_services.hdr);
 }
 
+/**
+ * efi_relocate_runtime_table() - relocate the runtime pointers
+ *
+ * Called by SetVirtualAddressMap(). The EFI runtime has no relocation
+ * entries, so every pointer that must follow the runtime to its virtual
+ * address is patched here.
+ *
+ * @offset:	new relocation offset of the runtime
+ */
 static void efi_relocate_runtime_table(ulong offset)
 {
 	ulong patchoff;
@@ -444,6 +383,10 @@ static void efi_relocate_runtime_table(ulong offset)
 			*pos += patchoff;
 	}
 
+	/* Relocate the system table pointers into the runtime */
+	systab.fw_vendor = (void *)systab.fw_vendor + patchoff;
+	systab.runtime = (void *)systab.runtime + patchoff;
+
 	/*
 	 * The entry for SetVirtualAddress() must point to a physical address.
 	 * After the first execution the service must return EFI_UNSUPPORTED.
@@ -467,86 +410,6 @@ static void efi_relocate_runtime_table(ulong offset)
 	efi_update_table_header_crc32(&efi_runtime_services.hdr);
 }
 
-/* Relocate EFI runtime to uboot_reloc_base = offset */
-void efi_runtime_relocate(ulong offset, struct efi_mem_desc *map)
-{
-#ifdef IS_RELA
-	struct elf_rela *rel = (void *)__efi_runtime_rel_start;
-#else
-	struct elf_rel *rel = (void *)__efi_runtime_rel_start;
-	static ulong lastoff = CONFIG_TEXT_BASE;
-#endif
-
-	debug("%s: Relocating to offset=%lx\n", __func__, offset);
-	for (; (uintptr_t)rel < (uintptr_t)__efi_runtime_rel_stop; rel++) {
-		ulong base = CONFIG_TEXT_BASE;
-		ulong *p;
-		ulong newaddr;
-
-		p = (void*)((ulong)rel->offset - base) + gd->relocaddr;
-
-		/*
-		 * The runtime services table is updated in
-		 * efi_relocate_runtime_table()
-		 */
-		if (map && efi_is_runtime_service_pointer(p))
-			continue;
-
-		debug("%s: rel->info=%#lx *p=%#lx rel->offset=%p\n", __func__,
-		      rel->info, *p, rel->offset);
-
-		switch (rel->info & R_MASK) {
-		case R_RELATIVE:
-#ifdef IS_RELA
-		newaddr = rel->addend + offset - CONFIG_TEXT_BASE;
-#else
-		newaddr = *p - lastoff + offset;
-#endif
-			break;
-#ifdef R_ABSOLUTE
-		case R_ABSOLUTE: {
-			ulong symidx = rel->info >> SYM_INDEX;
-			extern struct dyn_sym __dyn_sym_start[];
-			newaddr = __dyn_sym_start[symidx].addr + offset;
-#ifdef IS_RELA
-			newaddr -= CONFIG_TEXT_BASE;
-#endif
-			break;
-		}
-#endif
-		default:
-			printf("%s: Unknown relocation type %llx\n",
-			       __func__, rel->info & R_MASK);
-			continue;
-		}
-
-		/* Check if the relocation is inside bounds */
-		if (map && ((newaddr < map->virtual_start) ||
-		    newaddr > (map->virtual_start +
-			      (map->num_pages << EFI_PAGE_SHIFT)))) {
-			printf("%s: Relocation at %p is out of range (%lx)\n",
-			       __func__, p, newaddr);
-			continue;
-		}
-
-		debug("%s: Setting %p to %lx\n", __func__, p, newaddr);
-		*p = newaddr;
-		flush_dcache_range((ulong)p & ~(EFI_CACHELINE_SIZE - 1),
-			ALIGN((ulong)&p[1], EFI_CACHELINE_SIZE));
-	}
-
-#ifndef IS_RELA
-	lastoff = offset;
-#endif
-
-	/*
-	 * If on x86 a write affects a prefetched instruction,
-	 * the prefetch queue is invalidated.
-	 */
-	if (!CONFIG_IS_ENABLED(X86))
-		invalidate_icache_all();
-}
-
 /**
  * efi_set_virtual_address_map() - change from physical to virtual mapping
  *
@@ -561,7 +424,7 @@ void efi_runtime_relocate(ulong offset, struct efi_mem_desc *map)
  * @virtmap:		virtual address mapping information
  * Return:		status code
  */
-efi_status_t EFIAPI efi_set_virtual_address_map(
+static efi_status_t EFIAPI efi_set_virtual_address_map(
 			efi_uintn_t memory_map_size,
 			efi_uintn_t descriptor_size,
 			uint32_t descriptor_version,
@@ -662,7 +525,6 @@ efi_status_t EFIAPI efi_set_virtual_address_map(
 					   map->physical_start + gd->relocaddr;
 
 			efi_relocate_runtime_table(new_offset);
-			efi_runtime_relocate(new_offset, map);
 			ret = EFI_SUCCESS;
 			goto out;
 		}
@@ -703,3 +565,34 @@ efi_status_t efi_add_runtime_mmio(void *mmio_ptr, u64 len)
 
 	return EFI_SUCCESS;
 }
+
+/**
+ * efi_runtime_init() - initialize the pointers of the EFI runtime
+ *
+ * The EFI runtime contains no statically initialized pointers. This function
+ * sets them once U-Boot has been relocated.
+ */
+void efi_runtime_init(void)
+{
+	struct efi_runtime_services *rs = &efi_runtime_services;
+
+	rs->get_time = efi_get_time_boottime;
+	rs->set_time = efi_set_time_boottime;
+	rs->get_wakeup_time = (void *)efi_unimplemented;
+	rs->set_wakeup_time = (void *)efi_unimplemented;
+	rs->set_virtual_address_map = efi_set_virtual_address_map;
+	rs->convert_pointer = efi_convert_pointer;
+	rs->get_variable = efi_get_variable;
+	rs->get_next_variable_name = efi_get_next_variable_name;
+	rs->set_variable = efi_set_variable;
+	rs->get_next_high_mono_count = (void *)efi_unimplemented;
+	rs->reset_system = efi_reset_system_boottime;
+#ifdef CONFIG_EFI_RUNTIME_UPDATE_CAPSULE
+	rs->update_capsule = efi_update_capsule;
+	rs->query_capsule_caps = efi_query_capsule_caps;
+#else
+	rs->update_capsule = efi_update_capsule_unsupported;
+	rs->query_capsule_caps = efi_query_capsule_caps_unsupported;
+#endif
+	rs->query_variable_info = efi_query_variable_info;
+}
diff --git a/lib/efi_loader/runtime/efi_boottime.c b/lib/efi_loader/runtime/efi_boottime.c
index fcc985684929..8f45d17b0e99 100644
--- a/lib/efi_loader/runtime/efi_boottime.c
+++ b/lib/efi_loader/runtime/efi_boottime.c
@@ -6,11 +6,12 @@
  */
 
 #include <efi_loader.h>
+#include <efi_runtime.h>
 
-/* List of all events */
-LIST_HEAD(efi_events);
+/* List of all events, initialized by efi_boottime_init() */
+struct list_head efi_events;
 
-static u16 firmware_vendor[] = u"Das U-Boot";
+u16 efi_firmware_vendor[] = u"Das U-Boot";
 
 struct efi_system_table systab = {
 	.hdr = {
@@ -18,10 +19,7 @@ struct efi_system_table systab = {
 		.revision = EFI_SPECIFICATION_VERSION,
 		.headersize = sizeof(struct efi_system_table),
 	},
-	.fw_vendor = firmware_vendor,
 	.fw_revision = FW_VERSION << 16 | FW_PATCHLEVEL << 8,
-	.runtime = &efi_runtime_services,
 	.nr_tables = 0,
 	.tables = NULL,
 };
-
diff --git a/lib/efi_loader/runtime/efi_runtime.c b/lib/efi_loader/runtime/efi_runtime.c
index 3cf485071f93..2786cfcfebb2 100644
--- a/lib/efi_loader/runtime/efi_runtime.c
+++ b/lib/efi_loader/runtime/efi_runtime.c
@@ -299,34 +299,21 @@ out:
  *
  * Return:	EFI_UNSUPPORTED
  */
-static efi_status_t EFIAPI efi_unimplemented(void)
+efi_status_t EFIAPI efi_unimplemented(void)
 {
 	return EFI_UNSUPPORTED;
 }
 
+/*
+ * Only the header is initialized statically. A pointer in a static
+ * initializer needs a relocation that would have to be re-applied when
+ * SetVirtualAddressMap() moves the runtime. efi_runtime_init() fills in the
+ * service pointers from U-Boot proper instead, once it has been relocated.
+ */
 struct efi_runtime_services efi_runtime_services = {
 	.hdr = {
 		.signature = EFI_RUNTIME_SERVICES_SIGNATURE,
 		.revision = EFI_SPECIFICATION_VERSION,
 		.headersize = sizeof(struct efi_runtime_services),
 	},
-	.get_time = &efi_get_time_boottime,
-	.set_time = &efi_set_time_boottime,
-	.get_wakeup_time = (void *)&efi_unimplemented,
-	.set_wakeup_time = (void *)&efi_unimplemented,
-	.set_virtual_address_map = &efi_set_virtual_address_map,
-	.convert_pointer = efi_convert_pointer,
-	.get_variable = efi_get_variable,
-	.get_next_variable_name = efi_get_next_variable_name,
-	.set_variable = efi_set_variable,
-	.get_next_high_mono_count = (void *)&efi_unimplemented,
-	.reset_system = &efi_reset_system_boottime,
-#ifdef CONFIG_EFI_RUNTIME_UPDATE_CAPSULE
-	.update_capsule = efi_update_capsule,
-	.query_capsule_caps = efi_query_capsule_caps,
-#else
-	.update_capsule = efi_update_capsule_unsupported,
-	.query_capsule_caps = efi_query_capsule_caps_unsupported,
-#endif
-	.query_variable_info = efi_query_variable_info,
 };
-- 
2.53.0

