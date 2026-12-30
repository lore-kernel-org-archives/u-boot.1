Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C70606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 02:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xNyx+T0m;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ZN3AMWOs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F82B404F5;
	Wed, 30 Dec 2026 02:57:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3oTRNEXvp30F; Wed, 30 Dec 2026 02:57:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 37477404A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798599422;
	b=Fm6fEVH7fbLP7xBKeRmzROhue7u6QeZsj+vWVejPY+AEfo4eUznhejomiGnKuZAGuoyZ
	 S88IiHgVDZ+mbMMe99eVozusOdHKDp6/ex5GTDy+pz/TeHBqt6I27vi6lm6t/XMY/ZSaA
	 E4IaGmlKZrRyuR+XOFB11TvqjSW0hhbGU/uLkc/K2AJozGGsuse55f1B+JD+y4wM1Owcr
	 VvB9rOVqpL8eEte+HpPTW2cCOnA/pLh/Vp6/kYRckoXrr4Jy2wPWus7WnH+Y1wosIwUbQ
	 bHnRE7IfmgaF0u6vJejm4mQ8lkM+dPK7tdFxvC/48+qNY0sZw8nUk7VYtydCZTdxj1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798599422;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5y2ao+L4n09VR2vmEdP5TWuMYjyMfE427h32LE+rmD8=;
	b=pJ+C5DV0yOLeh5FdYCXO6Yjs/HvZYkUNdL1z8u1gdqcdxWTmh86XwyqKBr9ZDmApc54x
	 GRaFgG/Jo0IhJO/EL7XzMDom8XSM1SewHIeY+xnbd6vdX08SdpL9ymt3SUEultjPWXnUO
	 KIpC42qbPAYSOK2cyFGUHEsfAsBbS9Ffuj2ObVhOyFhv0gn8u21ngmws/lKLY9URns+6y
	 gpvk0D6wvnbYNh76mV3cilXEKN5ha1JzrQzATGreoczp2LJGTroTY3x9IM8OfdmElonP9
	 QXDq8KYjlZsJsSfKfrGzeekwaP4bwCw6p+rkW4DMJ2BnQefmJ18A1QZPnvHWHz5mW+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=ZN3AMWOs;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798599422;
	bh=5y2ao+L4n09VR2vmEdP5TWuMYjyMfE427h32LE+rmD8=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xNyx+T0m2eOjyeGJfa9c/IT18YKqNGWMV9vzGbSNIgkh3gI4YvbpFypt5O3CVw7o4
	 zXqXtpGLcwgDDji4dI10/nQG10al8o4XGjGQsIadhq2+/Sqr61h55YgadnvQw8kPZt
	 07tFSHwoNurOm1mv/HLUt9TFHEhfQSEC8KztuWN/iUAc+4dxMcyHcx53Tm4Va4yO9o
	 1lANLFwY+Cg3zPHuItZj4SysiQHRuUbo1p/cDJiJ0iXk6CpgZb4CCVaSrlnJP7t/J3
	 D3LfrTWqihADNuF1QDx/h0lyok4kQdyKwjhS9VntCTB0G/4WHC44kazSTWs4yAXF/w
	 ghIL4rjyY6R/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 37477404A8;
	Wed, 30 Dec 2026 02:57:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 52F402F5
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:28:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3917C40302
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:28:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NLEjAkFt2Isq for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 02:28:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 461E74029D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=ZN3AMWOs
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 461E74029D
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:28:44 +0000 (UTC)
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 27A053FCF0
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 02:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798597722;
 bh=5y2ao+L4n09VR2vmEdP5TWuMYjyMfE427h32LE+rmD8=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=ZN3AMWOsG5CfJMzYTdmDW7CzCaaA/20SUTR3Kmh86ID6exwysSp4madmEnr6cvcjF
 C6V8d/IYl9rsShrTfdxOBPfeNar1/MsLOyXyeTHkBI4Hv1PkUQDptsbllVb6eRSQp7
 T1a/u99WSuQk9lwdKrZQHUcorqxQY/m8A8ZltbqUevUuxjup/xIv56F9p07xF2MXxE
 ZZs+1t0zkBvvZeVY/Vn0EahT9KzcVwirkS5ct1zEqbenuXwuuIGZBoThMKv0ZX8Brh
 fa5uxh+4UIGtNUz2JpaxyBZ7pIdKXWMsEO1PgkX6mKQKQrC7A0Rrf8y9RoxXkapzXS
 2qJ//NP5jx/wo54eKf65eAaj1trcZcPlYAk4eCjh7MXRcluLbg874l4FWSmTqURuoI
 8rU5VxVWYEWyXGRbHe3r/eOf4aeU88j45DzdFL8a8+m0wKLylmv5dIqb7CD6rUnTfu
 /9G/3+PaU983/jOPA13QKsesQ7gPTpsC2J7uww7obJh2KsvUNfqtgHUIRIis4J7yjK
 mRLxTBsN2f5WUSZAYrpFAB3X1KVnGywQRfvx09hw43C3fF+NUwQTkN664xQKPtRzlt
 GVF2C38kIrf1keWMQPjEfP3q0dBlPABRZc7EUBmAHrWAn4T73PnfJUe1WhLCajgIqf
 uar+XO47sMIU56JWD1Wus2Bo=
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3bc0ef5835eso6762412a91.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:28:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798597720; x=1799202520;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5y2ao+L4n09VR2vmEdP5TWuMYjyMfE427h32LE+rmD8=;
 b=F02xawXCksNbViOYHPSH/lR4e2q4nykIQP/58ovq3tcrPtDdA+3U5GGfE/EApYiRUu
 Fbla/RP/Xn+KD5PyhhMTVR/OzW/0XWwXWwUUpHIuxpcXSh7nn71R9TKFJay6sO/AG9S/
 gpgh1+GGQ+Qn9NZbmyF6x+VwjCu3Wq4reeo7DoukZp/oRyBV9nuqs8XJqmLW4hPT1Pfb
 5LXwJswj3ybfoge8SqGOkycQNqccuA0TXWbq0pu/PP0mJhWIXQN+b6Il6ztiut+PAA+D
 OpuRd0QkRdriUMRaRsFz8s85q+Yt+1/oXh4t6XNVMu8cTCYbMyndl5+aQdZ9ZQfJBX5O
 sq8Q==
X-Gm-Message-State: AB4q+uHinMbUiag7pvYekF5BT3kqmmBvgCYiF1mtB0ItV8jqPL8+aAEb
 kOtm21GdUpElTbG5UmS+l+2l6vnT98IPb5kwFemwwGEGnfC+4CEE7NfGPULIDj1H2+li8iPOVCC
 SRHZ1FCp1DArW6HMeMrZOcCYUZZRBVynxL5Yj4EPTYpxFCD3O7i62DpWiQWsDNkJMheBP3EQ2K4
 jevn5H8HhdblaK/BZTRQ==
X-Gm-Gg: AZFdTZe4uSQ17HuCrk3vJKC85rDIWJ32U81rBzq+UVssNmFpOuYulTipiCcJ3HSgzjw
 f1dFyfsajDnp6K20Wgy2vM7Bau0Id9wu73Hn9BCIThCnYtNTRULJeVHzbAnxMhnqpoWV/2EEYOM
 rqFtL5NduXfsJpAKP6GucgxzA77qrabeTlAPvC31WASMtlB9Q2fRM7YZp2oQQbYUJZHgm2recgK
 zPLjKOoS40MKWlQJ3dGUmw29b8Cb25EYmuR/xJGr9JUVXIHH6UsYfqjwGkUyfS5O8UCP3QpyWnR
 kooqrdnqR+V/YfasZJxw3DJMVHZzfcMrbJm7XXg/qvt65Isc5mGtiJzlYearo0YM/NWOtvinFFp
 WteDkekdDhp9L0P1coBm5lfyuTWA4fRi8ZiXO2ApK6W7VBaajROUXXEasTg1CgJqtw88ptZkgPf
 /6b6dKrAC96f4otSWdsJ5bVdwYCYSGnLRD71ohImIc4BpNZdwQ0H1sC8NR+Oty8FdZ7eBU/lnlb
 1nokcj4LRgLSH2yQMA=
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id
 98e67ed59e1d1-3bbbb7c5becmr19370940a91.47.1798597720555; 
 Tue, 29 Dec 2026 18:28:40 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id
 98e67ed59e1d1-3bbbb7c5becmr19370926a91.47.1798597720083; 
 Tue, 29 Dec 2026 18:28:40 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-dee5-288a-331c-9741-5a56.dynamic-ip6.hinet.net.
 [2001:b011:3808:dee5:288a:331c:9741:5a56])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9ae221f3esm57145197a91.0.2026.12.29.18.28.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 18:28:39 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Marek Vasut <marek.vasut@mailbox.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 0/2] optee: fix two build failures with CONFIG_BOOTM_OPTEE
Date: Wed, 30 Dec 2026 02:25:24 +0000
Message-ID: <20261230022621.1522832-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 02:57:01 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two build failures with CONFIG_BOOTM_OPTEE:

- A 32-bit ARM board without CONFIG_ARMV7_NONSEC, for example an i.MX6
  board, does not compile: the callers of boot_jump_linux_via_optee()
  only see its prototype with that option.
- If the option is enabled where CONFIG_OPTEE_LIB is off, for example in
  an existing .config, the library stays off and the link fails. This
  also happens on ARM64 and on sandbox.

No defconfig in the tree is affected: the only two that enable the
option, warp7 and stm32mp13_dhcor, have CONFIG_ARMV7_NONSEC=y and
CONFIG_OPTEE_LIB=y.

To see both:

  make mx6qsabrelite_defconfig
  scripts/config -e BOOTM_OPTEE
  make olddefconfig
  make CROSS_COMPILE=arm-linux-gnueabihf-

Without the series this stops at an implicit declaration of
boot_jump_linux_via_optee() in arch/arm/lib/bootm.c, with patch 1 alone
at an undefined reference to optee_verify_bootm_image(), and with both
patches it builds.

Testing, with gcc 13.3:

- With the option enabled in the same way, mx6qsabrelite, am335x_evm
  (SPL with SPL_OS_BOOT), qemu_arm, mx28evk (ARMv5), rpi (ARMv6),
  stm32f746-disco (ARMv7-M), xilinx_zynqmp_r5 (ARMv7-R) and qemu_arm64
  fail to build without the series and with patch 1 alone, and build
  with both patches.
- qemu_arm built in that way, run in QEMU, starts Linux from a FIT
  through a "tee" loadable (a stub in place of OP-TEE).
- No board in the tree changes. With the plain defconfigs,
  arch/arm/lib/bootm.o disassembles the same before and after patch 1
  for all 746 32-bit ARM boards (the 103 with CONFIG_LTO compiled with
  -fno-lto), and all 1547 defconfigs give the same .config with and
  without the series.
- The series passed CI on my fork.
- Not run on hardware.

Not fixed here: the Integrator boards have no CONFIG_OF_CONTROL, and
there lib/optee/optee.c fails at the link as soon as the library is on,
with or without CONFIG_BOOTM_OPTEE. A separate patch fixes that ("lib:
optee: fix the link without OF_CONTROL").

No test is added: both are build failures in configurations that no
defconfig in the tree has. If a build of such a configuration in CI is
wanted, I can send a patch that adds "-a CONFIG_BOOTM_OPTEE=y" to the
qemu_arm test.py job.

The series is based on main (af98660d596) and also applies to next.

Aristo Chen (2):
  arm: bootm: fix BOOTM_OPTEE build without ARMV7_NONSEC
  lib: optee: select OPTEE_LIB for BOOTM_OPTEE

 arch/arm/include/asm/armv7.h | 6 ++++--
 arch/arm/lib/bootm.c         | 2 +-
 lib/optee/Kconfig            | 1 +
 3 files changed, 6 insertions(+), 3 deletions(-)


base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
-- 
2.43.0

