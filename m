Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E630606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LaSMC2cm;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DKfptDFt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CACDB41026;
	Sat, 19 Dec 2026 09:42:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YMLUzKFW-sSX; Sat, 19 Dec 2026 09:42:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B07D141048
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673372;
	b=fmT94AJZAnoFjmrzTt/LMwH/UXQZgtOf/ef4b7iM2UVFT8xPUkYJWGEh1E5noYamcpTr
	 8sIx/MaJjiUxBNt9lJPJhN42EQSoFKucn4+wHDSdBYLFpoBSCLTnaKxCw80R0B5kXy5nd
	 R0H9NMC3W4/UMfYXjFWa177FrVdNvael1Zv5PIkDt03KODa4563QTZ+AzQvsCXtbGoYVM
	 HbpTBEzs19LgRWlMSWUmBd9NhOPkwYyrms2r2mmBYWYMbERDKGapd1D8R97C7PA3XkpFp
	 aLrEyooAKUucCVnAAlncyjSYAQdJLbv69v+apdF/UK8PXkBkuJ05sp8M+sW5yWh+K3Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673372;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=cyyZhbKrVoJ1VwUASr2IIIlb54rQSTi5sLi8+y8YnHY=;
	b=WnVoBsV8fd83qNuSdzxBaK/hwTqUmVAjWm9fQpLygXFcfp4R++ltHjPm4+QeJkM7yYAK
	 Qrv3DO71eQkXV4RxvEmn1Hr4zwskGlmrHgaF8xSu/8ftwaD6qAE1Rd7P4nZAi8wuD7Ppx
	 JTgK8tigEtFrdLHJAzH5RET9D402gJMF2wzqNU75V1wiHjVUt+2PNy3mFVx8kKsHNIUzS
	 xjwAC+2TQNZvJrIx6xOUXoaXiWEOusmn76QnH8OE12GXIRlc4V6OtdNBxF5uL4elH9w7k
	 YHTRUxmyco+NoFU+tQvtmnRqOhkgxQM/Q/Ko10ysFzyexpFnuTebsRGpWtAtJfnxYkQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DKfptDFt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673372;
	bh=cyyZhbKrVoJ1VwUASr2IIIlb54rQSTi5sLi8+y8YnHY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LaSMC2cmlgtk2KGvo2a+iYksWhK3wxCkETEIl+3WHRAyVEWlv78bGxZ7F0+SgmUMW
	 ixZAy7re1TRKhQ9gEasWcSjmscAjiFxHLdCgRaOdlUjiK2OtniW9lRfhuHH/glPeWK
	 RqLnxa/NRlzYIMkxt8Rn8+hVjkr8DDjGYpgwA+hV5wcxhIDpWsGhb4I6BFX5pARKti
	 ZFdXhsNMxLFj3WK5+8NOU0vY/RloEnOzxwxRRFaSZALN7o37payjzQ5hzt9IgZcpb8
	 YaExuhE3HO55d/ySQhEIG/n+41HszXq0DzWhlqbrnfbQi2Et8jauj5h4BLDInhl4LZ
	 9bmLUN0lvrK1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B07D141048;
	Sat, 19 Dec 2026 09:42:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C8BACC6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:42:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AF38F41048
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:42:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aApiIOF0YQMP for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:42:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2ED5041026
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=DKfptDFt
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2ED5041026
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:42:49 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so23835445e9.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673368; x=1798278168;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cyyZhbKrVoJ1VwUASr2IIIlb54rQSTi5sLi8+y8YnHY=;
 b=DKfptDFtALgrF5fib751g+Xxt+PEKoPUKkRByN+t+JXWBuwK6KxWdD+s5TbUNitpE0
 ffDmHAXoIwOXXst2OAcLp7gqRvKo2Pwgi6TRYedoFc4yl8WfDxgiI+Do8omhPLbZaMZK
 20gYn2sA0BcP3VsY0jqWrMBBoUwb+PLGmn9Il0jrA/QHMi2jDcxe6uK5G4gwkibSWhf5
 1bZ9Rttt1sZsYJQd7OkE8Lj46YTiN9NMc5KRftFe5ItrNhWb+eoM03hoYS5kaL44gz1n
 Y7btD9F3VUK3FNoJukojNENbUKkcuCkCJVElsECVKfP4SFPwLm2R9rzMlYL4Bt6b5Y9z
 qLMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673368; x=1798278168;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cyyZhbKrVoJ1VwUASr2IIIlb54rQSTi5sLi8+y8YnHY=;
 b=a2Zu1e3EGRI+jgjNtSXzSCQ28G/fQrZO3MiUTuwd6AOmC5S2T/Y2ruA+YV3MHXWpj0
 ELR1uW/BlphX8UrPiPcqyCvTuiRK4wQzLoHVUlUDax4GbIRK7eryP/E4PJ7VBYBkdJqF
 vSmmKK75Rg6QHHOakbq4WY6XWI6EjQAnR0hUuOS26Wjz1RNWoRQuHzZ1n6+q59DaQ1vi
 dSXHHj0WAo5uCFU6TdBLh5RmG5hpB9zr768JxLUTT2x5s5ynAfNAYAUFknmzphm/wDtF
 SyaPVVd6QA1GWOYui4bjuAh2et7VDAxfzsTt7TLAOVRY940xT+dlEtHWDUmU69/P96Bu
 +k9g==
X-Forwarded-Encrypted: i=1;
 AL+hErETXC7D6B9xQok7v2Q08eP53xKX/euOjzz2H/7eIa8i7TaxC+VNDDcPafNeFAaQGofp3CI0lX0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHkws+/s6kE+b9YymmhrOL//E6Tv7uAsYUuWPgQ5ZHnmGQvMDiR
 EMeYMUUZaTs10LE74iITqtyK7HNesdQOBvW+igc5CUlRDYunGarLZPluP455ERLXPQ1BeuQd1Mc
 yXmdWxOo=
X-Gm-Gg: AZFdTZfpehOhmqQOAh1JNb0tryuuklWw5i0Ys13WpvQ/YtN3T+0ZKZiFZPG6p8ADJu2
 hMlE18RrGN9rJWz2oO0y/HBbzPZkorj2MxNigfZnqBAdhK7jlIc+KK7LGsbmwWo/xhVD6Ge0ESm
 C8XGOwzxJZRI8znFZIQNWmIol2iov06UXxVGHXnVXB/askMSs3UqSFGbv92aM/kq8Nd1Z5Aenmx
 VhyCD2qynHPD2XKNrUP0H/98KENC8uPr27N4F7te9h+F/46/WYlSeTpcbDczDZm0jE8nU323k0w
 eBqgM2zZxzXXCb0QxgB+TVDyQFHo0yZ7w1h8dSVMU0pvf1Qn/AWlI2xRoEKiUgYrRM0NdeVqLiq
 8RrB5/7aY1ynk8dNwdjdkXrMOhogbpODRuKazu3+LidkseJwFRwST+zu11LBVvh4dMn+xo3exrK
 14AyF7eCtKUm/q8ekOO4SIOJlFrmXhjvAe8ch9qF/s6VSonWV0m0CZsabk0FsKkvm7CuLiuxe0H
 4F2Rvn1gVLEWnPPVbQsM9IakinZwlFgTiULQAc8wl5sreJgtBS+9okFO7YphAQ358ZUT2z/m710
 JqzMImZNZltsuQs6CYbdz8uAIKGR05iVwWw5iqfiOP0/aiLPlgIaCiWz6GtPd1jj2PMGMrgukd6
 kblPi0z0iQsN4kmZU5ZwO1iplJRdy+4R4aYsILv58QJX1GkLfC2xIk9Y+GTQiRxNLAPYKU3nAhJ
 WRrT9J40PEiZJVYW3OQv5dlOUaceNYWDy4OwMMdwNLqWa7WfgudoyaVhvu1Pm8enwopKqzs5GtT
 sTOveTaqrnfnSY6SX1aoceowFvgXgcwTNxg8aXeVTgnAR/+ZqTeD+oRmzLbHx2jfRWJXpwRhPV3
 MUekXyF4JfGjRFDBAltYAeZ7bZS3KslumXtxPAAUACAj4+uoxHVBBeHjXLAxLwVgrMPrkQ2Fv6n
 6OT48P0gN08wiWOlo6LnTsGvQJe910NWW3oQ1704LJQtBRcvwNxIFbg+xVlu7vL/cPR5PZ49HxT
 4iWxfoiKNDbA==
X-Received: by 2002:a05:600c:1d25:b0:4bd:a0a3:4dab with SMTP id
 5b1f17b1804b1-4bdb256f797mr16632025e9.29.1797673367570; 
 Sat, 19 Dec 2026 01:42:47 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.42.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:42:47 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 00/22] Make EFI runtime PC-relative
Date: Sat, 19 Dec 2026 11:40:45 +0200
Message-ID: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

The patchset seems bit, but in realtity 80% of the patches are moving
code around.

The EFI runtime services are currently spread across lib/efi_loader,
drivers, arch and board code. Whatever has to survive
ExitBootServices() is annotated with __efi_runtime, __efi_runtime_data
or __efi_runtime_rodata and the linker scripts collect the annotated
sections into the EFI runtime region. This has worked for years, but
it has a few problems:

- Nothing verifies that runtime code only uses runtime code and data.
  A missing annotation, a printf() or a call to a helper that lives in
  U-Boot proper works fine while booting and crashes once the OS calls
  the service, after the memory has been reclaimed.
- The compiler is free to emit things outside the annotated sections:
  jump tables, string literals, compiler generated helpers. We work
  around  by splitting .text to .text and .text_rest while emitting
  the efi runtime services code in between.
- Statically initialized pointers need relocations. These are kept in
  .efi_runtime_rel and efi_runtime_relocate() applies them after U-Boot
  relocates and once more on SetVirtualAddressMap(). That puts per
  architecture knowledge of relocation types (R_RELATIVE, R_ABSOLUTE,
  REL vs RELA etc for every arch) in the EFI loader. On top of that
  it makes applying proper memory permissions for runtime code
  complex.

This series takes the approach the Linux EFI stub uses. Everything
needed at runtime moves to lib/efi_loader/runtime/. The directory is
compiled with -fPIE and hidden visibility, partially linked into
efi_rt.o and its allocatable sections are prefixed with .efi_rt by
objcopy. The linker scripts only need to collect .efi_rt*. Code in that
directory needs no annotations and whatever the compiler generates for
it ends up in the runtime region.

Helpers that both U-Boot proper and the runtime need are treated
specially. Instead of copying them we compile them for U-Boot
proper and recompile them locally for the runtime services,
isolating them from the rest of the binary.

A few preparatory patches split crc32(), the u16 string helpers, the
SMCCC calls, invoke_psci_fn() and the BCM283x and Layerscape reset
code into their own files. The runtime builds those files a second
time with its own flags and makes the symbols local to efi_rt.o.

patches 1-4: Preparatory patches that split functions needed by both
             U-Boot proper and the new efi_rt.o + a Makegile to compile
	     them
patches 5-19: Move around all the efi_runtime_* annotated objects.
              No functional change
patches 20-22: Remove the annotations completely, make all the code
               PC-relative and add checks

The last patch adds scripts/check_efi_runtime.sh, which fails the
build if
- a dynamic relocation of u-boot, which is linked with -pie, lands in
  the runtime region, i.e something there would need patching when the
  runtime moves
- efi_rt.o references a symbol it does not define, or reads the GOT

Memory permissions
------------------
Since the runtime is now a single object, its code, read-only data and
data arrive as distinct .efi_rt.text, .efi_rt.rodata and .efi_rt.data
sections. Mapping them RX, RO and RW and describing them in an
EFI_MEMORY_ATTRIBUTES_TABLE becomes a matter of grouping and aligning
them in the linker script.

More importantly, SetVirtualAddressMap() no longer writes to runtime
code. With relocations applied at SetVirtualAddressMap() time, the
code and rodata had to be writable during that call, so restricting
their permissions meant remapping the region RWX before patching it.

RELR
----
U-Boot proper could move to RELR (-z pack-relative-relocs) to shrink
the relocation information. Today the EFI runtime is the second
consumer of relocation entries, with its own parser in the EFI loader.
but because RELR is emitted in the final linking steps we can not
preserve the runtime relocations only.

Another option is to keep the static initializers and, at build time,
parse the RELR  entries that land in the runtime region
and emit them into a dedicated efi_runtime_dyn section, which
SetVirtualAddressMap() applies with the virtual offset. That would
keep the C code untouched, but
- it needs a build time tool that understands the relocation formats
  of every architecture we support, which is what this series tries to
  get rid of
- the runtime would still have to be patched in place, so any fixup
  in code or rodata means writable mappings during
  SetVirtualAddressMap()
- We would still need a script to make sure runtime services
  do not call U-Boot proper code post ExitBootServices

Known limitations
-----------------
- SetVirtualAddressMap() itself still runs from boot time code, as it
  did before. Moving it into the runtime needs the virtual address
  change events and the runtime MMIO list to be allocated as runtime
  data. But given that OS'es calls it immediately after ExitBootServices
  before reclaiming the memory and that the series is alrady quite
  large, I'd prefer fixing this on a later patchset.
- The sandbox linker script still collects the old efi_runtime_text
  and efi_runtime_data sections, so the sandbox runtime region is
  empty, as it was before this series. The relocation check has
  nothing to look at there, but the undefined symbol check still runs.
  Also moving the sandbox reset functions makes little sense.
  It does not have a MMU and it does not relocate itself and we
  aren't booting an OS. Moving the runtime functions for sandbox
  is impossible, since it eventually links to libc and these would
  emit .got.plt entries.

Ilias Apalodimas (22):
  lib: crc32: Move the watchdog variants to their own file
  lib: charset: Move u16_strncmp() and u16_strnlen() to their own file
  arm: armv8: Move the SMCCC v1.2 call to its own file
  efi_loader: Add a directory for the EFI runtime
  efi_loader: Move the runtime part of efi_runtime.c
  efi_loader: Move the runtime part of efi_var_mem.c
  efi_loader: Move the runtime part of efi_var_common.c
  efi_loader: Move the runtime part of efi_variable.c
  efi_loader: Move the runtime part of efi_variable_tee.c
  efi_loader: Move the runtime data of efi_boottime.c
  efi_loader: Move the runtime data of efi_debug_support.c
  firmware: psci: Move invoke_psci_fn() to its own file
  efi_loader: Move the PSCI implementation of ResetSystem()
  arm: bcm283x: Move the watchdog reset to its own file
  efi_loader: Move the BCM283x implementation of ResetSystem()
  armv8: layerscape: Move the reset to its own file
  efi_loader: Move the Layerscape implementation of ResetSystem()
  efi_loader: Move the x86 implementation of ResetSystem()
  efi_loader: Move the RISC-V SBI implementation of ResetSystem()
  efi_loader: Remove the EFI runtime section annotations
  efi_loader: Remove the relocations of the EFI runtime
  efi_loader: Check the EFI runtime at build time

 MAINTAINERS                                   |   2 +
 Makefile                                      |   9 +
 arch/arm/config.mk                            |   2 +-
 arch/arm/cpu/armv7/smccc-call.S               |   4 -
 arch/arm/cpu/armv8/Makefile                   |   2 +-
 arch/arm/cpu/armv8/fsl-layerscape/Makefile    |   1 +
 arch/arm/cpu/armv8/fsl-layerscape/cpu.c       |  47 +-
 arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c |  30 ++
 arch/arm/cpu/armv8/smccc-call-1_2.S           |  62 +++
 arch/arm/cpu/armv8/smccc-call.S               |  55 --
 arch/arm/cpu/armv8/u-boot.lds                 |  14 +-
 arch/arm/cpu/u-boot.lds                       |  14 +-
 .../arm/include/asm/arch-fsl-layerscape/soc.h |   2 +
 arch/arm/mach-bcm283x/Makefile                |   2 +-
 arch/arm/mach-bcm283x/include/mach/wdog.h     |   2 +
 arch/arm/mach-bcm283x/reset.c                 |  62 +--
 arch/arm/mach-bcm283x/reset_cpu.c             |  31 ++
 arch/arm/mach-renesas/u-boot-rsip.lds         |  14 +-
 arch/arm/mach-zynq/u-boot.lds                 |  14 +-
 arch/riscv/cpu/u-boot.lds                     |  14 +-
 arch/sandbox/config.mk                        |   4 +-
 arch/sandbox/cpu/start.c                      |   3 +-
 arch/sandbox/cpu/u-boot.lds                   |   7 -
 arch/x86/cpu/u-boot-64.lds                    |  22 +-
 arch/x86/cpu/u-boot.lds                       |  22 +-
 arch/x86/lib/sections.c                       |   4 -
 common/board_r.c                              |   5 +-
 doc/api/efi.rst                               |  19 +
 doc/conf.py                                   |   3 -
 drivers/firmware/Makefile                     |   2 +-
 drivers/firmware/psci.c                       |  49 +-
 drivers/firmware/psci_call.c                  |  27 +
 drivers/sysreset/sysreset_x86.c               |  26 -
 examples/api/Makefile                         |   1 +
 include/asm-generic/sections.h                |   1 -
 include/efi_loader.h                          |  64 +--
 include/efi_runtime.h                         |  82 +++
 include/efi_variable.h                        |  10 +-
 include/linux/psci.h                          |   6 +
 lib/Makefile                                  |   6 +-
 lib/charset.c                                 |  32 --
 lib/crc32.c                                   |  69 +--
 lib/crc32_wd.c                                |  55 ++
 lib/efi_driver/Makefile                       |   1 -
 lib/efi_loader/Makefile                       |   5 +-
 lib/efi_loader/efi_boottime.c                 |  32 +-
 lib/efi_loader/efi_debug_support.c            |   3 +-
 lib/efi_loader/efi_runtime.c                  | 506 ++----------------
 lib/efi_loader/efi_var_common.c               |  24 -
 lib/efi_loader/efi_var_mem.c                  | 387 +-------------
 lib/efi_loader/efi_variable.c                 | 232 +-------
 lib/efi_loader/efi_variable_tee.c             |  47 +-
 lib/efi_loader/runtime/Makefile               |  92 ++++
 lib/efi_loader/runtime/efi_boottime.c         |  25 +
 lib/efi_loader/runtime/efi_debug_support.c    |  11 +
 lib/efi_loader/runtime/efi_reset_bcm283x.c    |  47 ++
 lib/efi_loader/runtime/efi_reset_layerscape.c |  35 ++
 lib/efi_loader/runtime/efi_reset_psci.c       |  31 ++
 .../runtime}/efi_reset_riscv.c                |   8 +-
 lib/efi_loader/runtime/efi_reset_x86.c        |  32 ++
 lib/efi_loader/runtime/efi_runtime.c          | 319 +++++++++++
 lib/efi_loader/runtime/efi_var_common.c       |  33 ++
 lib/efi_loader/runtime/efi_var_mem.c          | 391 ++++++++++++++
 lib/efi_loader/runtime/efi_variable.c         | 241 +++++++++
 lib/efi_loader/runtime/efi_variable_tee.c     |  56 ++
 lib/efi_loader/runtime/visibility.h           |  13 +
 lib/u16_string.c                              |  42 ++
 scripts/check_efi_runtime.sh                  |  76 +++
 test/boot/bootflow.c                          |   2 +-
 tools/Makefile                                |   1 +
 70 files changed, 1914 insertions(+), 1680 deletions(-)
 create mode 100644 arch/arm/cpu/armv8/fsl-layerscape/reset_cpu.c
 create mode 100644 arch/arm/cpu/armv8/smccc-call-1_2.S
 create mode 100644 arch/arm/mach-bcm283x/reset_cpu.c
 create mode 100644 drivers/firmware/psci_call.c
 create mode 100644 include/efi_runtime.h
 create mode 100644 lib/crc32_wd.c
 create mode 100644 lib/efi_loader/runtime/Makefile
 create mode 100644 lib/efi_loader/runtime/efi_boottime.c
 create mode 100644 lib/efi_loader/runtime/efi_debug_support.c
 create mode 100644 lib/efi_loader/runtime/efi_reset_bcm283x.c
 create mode 100644 lib/efi_loader/runtime/efi_reset_layerscape.c
 create mode 100644 lib/efi_loader/runtime/efi_reset_psci.c
 rename lib/{efi_driver => efi_loader/runtime}/efi_reset_riscv.c (79%)
 create mode 100644 lib/efi_loader/runtime/efi_reset_x86.c
 create mode 100644 lib/efi_loader/runtime/efi_runtime.c
 create mode 100644 lib/efi_loader/runtime/efi_var_common.c
 create mode 100644 lib/efi_loader/runtime/efi_var_mem.c
 create mode 100644 lib/efi_loader/runtime/efi_variable.c
 create mode 100644 lib/efi_loader/runtime/efi_variable_tee.c
 create mode 100644 lib/efi_loader/runtime/visibility.h
 create mode 100644 lib/u16_string.c
 create mode 100755 scripts/check_efi_runtime.sh

--
2.53.0

