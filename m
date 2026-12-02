Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0444606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 03:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DUmw+d1Z;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=dKK5inru
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A40680F41;
	Wed,  2 Dec 2026 03:44:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hjmr2m4MAHli; Wed,  2 Dec 2026 03:44:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D9FCA80F30
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796183049;
	b=B+15gL4UC2Ss839DJLq+mCgnEK5frJQSgaVYBtloGO7thyMRU6MFxXhBy4HL/duvxKMc
	 +86Oo29uq2xOKdeEzb2AMza9o1GWH0PJ7up34cdh3nXzeV1PFQN9dV/MBbX0QfaIblEMY
	 RLPd+Ufhq6hHwwmBghZor5eyf57zNFvksbWP7m58Hl0/JyEL11W2lCo5Uy26pUcPd3typ
	 2ccMCdHpUdywBj4zcpo2i3hC76SmRxp27c2LHY1XXSIfA+vIb89EjShCYDTitU2KKVtmZ
	 sJZDGizqZjBiS8pSKtbfPfaEpWlVBhHf6b9Q10KlDARA2FaqCAOXG47rNGOXN2gYLxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796183049;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JWvAqlH81cV/THFZZsPhndt2ZmMW3fWUHm4xG4GLnH8=;
	b=gZhpF9xeDrpZe2NApPxSblMSvAxvlpbmqJiAJ0Tz9JRS6EMfuxPtwTT7loQf0qhgBfdA
	 /WGS62+RUvcNQgfrJfzPnScXz7iH0/SN3JZWDRn8OTnqK5C6LuzfAmzg1IG2cXNNAIGlo
	 lkeJ5chQUkeOTndPp4t5moS/6zVJvudEtSUtKY1oDzVmyQLeJDmOR41xnWgOL8ukRxmva
	 oDaP4oR/znH52w+u1mFDfcYbNP1iMzPkt1ePdLHiNIUQoUnGP90qxU6MDMFZR22OqfrcQ
	 krVsOGyekvkF9nJoeR2EQT611hdr/xfU2vqXP9Z4Tm6+twmoUDyiHClIdwWOZUYyd8w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796183049;
	bh=JWvAqlH81cV/THFZZsPhndt2ZmMW3fWUHm4xG4GLnH8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DUmw+d1ZUQoNVPx06mKUnxtCiaUSsvMFplcr7lypqKpedBSoY1OdQwwl6bzgoqEio
	 0IY3aL6xJKxZwWiPRIYoCEYkScSKNXgb6hGpzJyOwL6MIgsvh1wMUY4urvBpshYPbv
	 2FGU2Ilv55DgRgy2zB9RYWyl6AsgaAbeppOPqHvBoq1VTT9r71CiHV4d2YaJJjZkU4
	 bHi5OOJUnXQQLRPtXhZ8/F91L7Mh+1rCHwn+vGIfir7E7IWbgf4OFCEbVI7Q8qS3ul
	 /GSJx9rrj7aLAQuSjGK/ZEV1slu6jHB95A7NDOOSl5s9FkkL09AYokdpidLA5R7Y6y
	 3zf6ZH3kXr0uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D9FCA80F30;
	Wed,  2 Dec 2026 03:44:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C8AC2E4
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:44:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8C76460730
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:44:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wKjUT6no6adI for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 03:44:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 604E360754
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::b12a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12a; helo=mail-yx1-xb12a.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=dKK5inru
Received: from mail-yx1-xb12a.google.com (mail-yx1-xb12a.google.com
 [IPv6:2607:f8b0:4864:20::b12a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 604E360754
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 03:44:01 +0000 (UTC)
Received: by mail-yx1-xb12a.google.com with SMTP id
 956f58d0204a3-67be9601f31so10907357d50.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 19:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796183040; x=1796787840;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JWvAqlH81cV/THFZZsPhndt2ZmMW3fWUHm4xG4GLnH8=;
 b=dKK5inrudatgj/V1r9/cCLnfQ08lIzxgI0uOENY82T75Vzfbs/H8wLQwn4ZaDcjDhH
 Omy2X26MqS/HyMwdZVWF6ChJnapXIMx5y2KWPuqi400FFlKF2h+ccgQhx6dS+eemR9gL
 Ic5RxydbjwxaSjM0m4laKQlCPmzPw08/gK/dGZpVLNVXDJq6tOSEBe8HCC23l20EWsIc
 ZW4HZo4mP3D1HuT6uKC0GmKYxEEWGcxiWbH2MWErRbMOyZabcg7Nv3TE4u8CqK1VJUpv
 innm7p2dttBPrqpnmVBdoO4mUez+Z6AnXp3A2ZnBsf9M2KKmih2nqwSTZQP46rXBHbcz
 3ocA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796183040; x=1796787840;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JWvAqlH81cV/THFZZsPhndt2ZmMW3fWUHm4xG4GLnH8=;
 b=D/Nf0Q24UC/hx+JryUrxnhYA/Bk3VDQiZjVjWy6+kpM9W2pzhjFVM4JUz6xPhMS3O4
 9g8Rp5slkH/E4GutU4rPJ6IlkgvG8q3ZFFm6BSGmBwEyledMp3q+87+6Ipupu9EoTOGa
 edYbqKZ6eQOWoBZJLUJ/AxRuv5nDvBVFdlqhY6rCzBkcLYP5/D6cKUKamXXUAYMWYrht
 Zv3CKNjJPBdgGAlvq2FT5icRGUt0X8qgzUhQiLXafrsggQCDngsI1C3dlwjZjXJVuTRM
 geWdz+tvguwFH3+gVbeCdYqykp2ru6m2GC/5I0ofnBzmyBWUngbZiCNGNH136r5YoQlH
 xcqg==
X-Forwarded-Encrypted: i=1;
 AL+hErEkg2tVmPcyRbP9deQNjwDoNUTVE1yCPShn/YR3fFBQfT967D6zDuDpEJDJ96O8WNiLgDAPfc4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/C7nT6i/YycGVPcRNgCo+OmBrkErTyl7Rz3nLcgp+S2o9x1NAJ
 3oMFd4ostDhFk0dKeMKSFKsGxOffS4WOBH48fY6Yvz+sSoGidR5unPRGNAbZd7I8JAs=
X-Gm-Gg: AZFdTZfTnuIZIMI9fnuDW/WLndHYURmojKszSw+YZcpCsDAk7iIoxcJmL/bxUQQPUUa
 phCcN80+/hAzMYJnzi5nQeMrcIECQR6xmbQfvMyeMdLfvLZYCc+ptm3WqbB2sL1xG9OCW0llI6P
 415HzDcQBy/kXl9XJq24blg5cyrAgRBpddJ/rSahz8zKYPZIlX/ykeVK6YecwVcBqcOyFwAhon4
 ohZEGieX23eJnKo2h16/GtwVixKEmMOj5rpk9ERiG7GVm9hWW8CV4NugDMZN7zeLDQJFMxNIvcr
 HqxXgsrRw05QszEzzWcluz5gcrX49cA9y+fGmfIJcHZ/kBqSMMsAseJP+Ugn0R+/+HewRJxaEwV
 WnjYUPYOzBTxMlrvWI/GwhbYOE0UUxRMZGDJ65daAnBVPAi2fxjYt3VaJl5KQK5LnJN2i3tpcd4
 VLZs666mYScjU7fMewTxmbQY77jHxsHwFD8Tf3gGKvFmcQV0xUIXkGtEsKyzn6T0Grp4ErlgpX+
 J3/16FZl5g3053P03P5zi6bF+bk3ovhpSkzDxSH+rDqkXLxyJmV/0AoTkuVcy52YKYaoqfdcJZj
 Hid/5yek+C6wln2sXKfy1Pg6qu4ubWgUzeIcvqwv2NAJnPvH23FtGTsO8l3FyYh8NDvXDOcOQ5x
 LDxqYCT8=
X-Received: by 2002:a05:690e:d50:b0:67d:a590:f35e with SMTP id
 956f58d0204a3-67df450aae2mr11132833d50.107.1796183039862; 
 Tue, 01 Dec 2026 19:43:59 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:f185:d25e:ebb6:9af])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67df337bfd7sm18170689d50.15.2026.12.01.19.43.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 19:43:59 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Tue, 01 Dec 2026 21:43:56 -0600
Subject: [PATCH 4/4] doc: tenstorrent: Add atlantis-evb
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-atlantis-v1-4-0533117f3090@oss.tenstorrent.com>
References: <20261201-atlantis-v1-0-0533117f3090@oss.tenstorrent.com>
In-Reply-To: <20261201-atlantis-v1-0-0533117f3090@oss.tenstorrent.com>
To: Yao Zi <me@ziyao.cc>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Hiago De Franco <hfranco@baylibre.com>, Yixun Lan <dlan@kernel.org>, 
 Raymond Mao <raymond.mao@riscstar.com>, E Shattow <e@freeshell.de>, 
 Zhuxu Ran <zhuxu_ran@zohomail.com>, Guodong Xu <guodong@riscstar.com>, 
 Stefan Roese <stefan.roese@mailbox.org>, 
 Chris Packham <judge.packham@gmail.com>, Adam Ford <aford173@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
X-Mailer: b4 0.15.1
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add documentation on how to build U-Boot and test it on the tt-atlantis
machine in QEMU.

Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 doc/board/index.rst                    |   1 +
 doc/board/tenstorrent/atlantis-evb.rst | 366 +++++++++++++++++++++++++++++++++
 doc/board/tenstorrent/index.rst        |   9 +
 3 files changed, 376 insertions(+)

diff --git a/doc/board/index.rst b/doc/board/index.rst
index cc1d181a8e1..6119e93a4e8 100644
--- a/doc/board/index.rst
+++ b/doc/board/index.rst
@@ -67,6 +67,7 @@ Board-specific doc
    starfive/index
    ste/index
    tbs/index
+   tenstorrent/index
    thead/index
    theobroma-systems/index
    ti/index
diff --git a/doc/board/tenstorrent/atlantis-evb.rst b/doc/board/tenstorrent/atlantis-evb.rst
new file mode 100644
index 00000000000..57059d75f6a
--- /dev/null
+++ b/doc/board/tenstorrent/atlantis-evb.rst
@@ -0,0 +1,366 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+Tenstorrent Atlantis EVB
+========================
+
+The Tenstorrent Atlantis Development platform is based on the Atlantis SoC containing 8 RVA23
+compliant Ascalon cores.
+
+Building
+~~~~~~~~
+1. You can use a custom RISC-V toolchain that you've added to PATH, or use a distro packaged
+one. If using the latter, change step 2 to use CROSS_COMPILE=riscv64-linux-gnu-
+
+2. Then build U-Boot as following:
+
+   .. code-block:: console
+
+      cd <U-Boot-dir>
+      make O=build tenstorrent_atlantis_defconfig
+      CROSS_COMPILE=riscv64-unknown-linux-gnu- make O=build -j$(nproc)
+
+This will generate ``build/u-boot.bin``
+
+Testing
+~~~~~~~
+This U-Boot build can be tested with the tt-atlantis machine from QEMU master.
+The tt-atlantis QEMU machine doesn't support booting from boot media yet. U-Boot
+can be tested by loading it via the -kernel argument in QEMU. This runs qemu's
+bundled OpenSBI rom in M-mode and then jumps to U-Boot in S-mode. Booting Linux
+that is sideloaded into memory is possible.
+
+Sample boot log
+~~~~~~~~~~~~~~~
+   .. code-block:: none
+
+      $ ../qemu/build/qemu-system-riscv64 -version
+      QEMU emulator version 11.1.50 (v11.1.0-3077-g73294d096c)
+      Copyright (c) 2003-2026 Fabrice Bellard and the QEMU Project developers
+
+      $ ../qemu/build/qemu-system-riscv64 -M tt-atlantis -nographic -kernel build/u-boot.bin -device loader,addr=0x10000000,file=Image -device loader,addr=0xe000000,file=rootfs.cpio
+
+      OpenSBI v1.8.1
+         ____                    _____ ____ _____
+        / __ \                  / ____|  _ \_   _|
+       | |  | |_ __   ___ _ __ | (___ | |_) || |
+       | |  | | '_ \ / _ \ '_ \ \___ \|  _ < | |
+       | |__| | |_) |  __/ | | |____) | |_) || |_
+        \____/| .__/ \___|_| |_|_____/|____/_____|
+              | |
+              |_|
+
+      Platform Name               : Tenstorrent Atlantis RISC-V Machine
+      Platform Features           : medeleg
+      Platform HART Count         : 8
+      Platform HART Protection    : pmp
+      Platform IPI Device         : aia-imsic
+      Platform Timer Device       : aclint-mtimer @ 1000000000Hz
+      Platform Console Device     : uart8250
+      Platform HSM Device         : ---
+      Platform PMU Device         : ---
+      Platform Reboot Device      : ---
+      Platform Shutdown Device    : ---
+      Platform Suspend Device     : ---
+      Platform CPPC Device        : ---
+      Firmware Base               : 0x0
+      Firmware Size               : 407 KB
+      Firmware RW Offset          : 0x40000
+      Firmware RW Size            : 151 KB
+      Firmware Heap Offset        : 0x55000
+      Firmware Heap Size          : 67 KB (total), 1 KB (reserved), 14 KB (used), 51 KB (free)
+      Firmware Scratch Size       : 4096 B (total), 1464 B (used), 2632 B (free)
+      Runtime SBI Version         : 3.0
+      Standard SBI Extensions     : time,rfnc,ipi,base,hsm,pmu,dbcn,fwft,legacy,dbtr,sse
+      Experimental SBI Extensions : none
+
+      Domain0 Name                : root
+      Domain0 Boot HART           : 4
+      Domain0 HARTs               : 0*,1*,2*,3*,4*,5*,6*,7*
+      Domain0 Region00            : 0x0000000000000000-0x000000000003ffff M: (F,R,X) S/U: ()
+      Domain0 Region01            : 0x0000000000040000-0x000000000007ffff M: (F,R,W) S/U: ()
+      Domain0 Region02            : 0x00000000a2180000-0x00000000a2180fff M: (I,R,W) S/U: ()
+      Domain0 Region03            : 0x00000000a2188000-0x00000000a2188fff M: (I,R,W) S/U: ()
+      Domain0 Region04            : 0x00000000d4110000-0x00000000d4110fff M: (I,R,W) S/U: (R,W)
+      Domain0 Region05            : 0x00000000a0000000-0x00000000a01fffff M: (I,R,W) S/U: ()
+      Domain0 Region06            : 0x00000000cc000000-0x00000000cfffffff M: (I,R,W) S/U: ()
+      Domain0 Region07            : 0x0000000000000000-0xffffffffffffffff M: () S/U: (R,W,X)
+      Domain0 Next Address        : 0x0000000000200000
+      Domain0 Next Arg1           : 0x000000007fe00000
+      Domain0 Next Mode           : S-mode
+      Domain0 SysReset            : yes
+      Domain0 SysSuspend          : yes
+
+      Boot HART ID                : 4
+      Boot HART Domain            : root
+      Boot HART Priv Version      : v1.12
+      Boot HART Base ISA          : rv64imafdcvhg
+      Boot HART ISA Extensions    : smaia,smstateen,sscofpmf,sstc,zicntr,zihpm,zkr,zicboz,zicbom,svpbmt,sdtrig,svade,ssstateen
+      Boot HART PMP Count         : 16
+      Boot HART PMP Granularity   : 2 bits
+      Boot HART PMP Address Bits  : 54
+      Boot HART MHPM Info         : 16 (0x0007fff8)
+      Boot HART Debug Triggers    : 2 triggers
+      Boot HART MIDELEG           : 0x0000000000003666
+      Boot HART MEDELEG           : 0x0000000000f4b509
+
+
+      U-Boot 2027.01-rc3-00044-gad3de852aba9-dirty (Dec 01 2026 - 20:43:21 -0600)
+
+      CPU:   tenstorrent,ascalon-xg
+      Model: Tenstorrent Atlantis development platform
+      DRAM:  2 GiB (total 4 GiB)
+      Core:  20 devices, 8 uclasses, devicetree: separate
+      Loading Environment from nowhere... OK
+      In:    serial@d4110000
+      Out:   serial@d4110000
+      Err:   serial@d4110000
+      Net:   No ethernet found.
+      Hit any key to stop autoboot: 0
+      Cannot persist EFI variables without system partition
+      => bdinfo
+      boot_params = 0x0000000000000000
+      DRAM bank   = 0x0000000000000000
+      -> start    = 0x0000000000000000
+      -> size     = 0x0000000080000000
+      DRAM bank   = 0x0000000000000001
+      -> start    = 0x0000000180000000
+      -> size     = 0x0000000080000000
+      flashstart  = 0x0000000000000000
+      flashsize   = 0x0000000000000000
+      flashoffset = 0x0000000000000000
+      baudrate    = 115200 bps
+      relocaddr   = 0x000000007ff8f000
+      reloc off   = 0x000000007fd8f000
+      Build       = 64-bit
+      current eth = unknown
+      eth-1addr   = (not set)
+      IP addr     = <NULL>
+      fdt_blob    = 0x000000007f76bf60
+      lmb_dump_all:
+       memory.count = 0x2
+       memory[0]      [0x0-0x7fffffff], 0x80000000 bytes, flags: none
+       memory[1]      [0x180000000-0x1ffffffff], 0x80000000 bytes, flags: none
+       reserved.count = 0x4
+       reserved[0]    [0x0-0x7ffff], 0x80000 bytes, flags: no-map
+       reserved[1]    [0x7e76bf50-0x7fffffff], 0x18940b0 bytes, flags: no-overwrite
+       reserved[2]    [0x1ffc00000-0x1ffc00fff], 0x1000 bytes, flags: no-notify, no-overwrite
+       reserved[3]    [0x1fffd8000-0x1ffffffff], 0x28000 bytes, flags: no-notify, no-overwrite
+      devicetree  = separate
+      serial addr = 0x00000000d4110000
+       width      = 0x0000000000000004
+       shift      = 0x0000000000000002
+       offset     = 0x0000000000000000
+       clock      = 0x000000000bebc200
+      boot hart   = 0x0000000000000004
+      firmware fdt= 0x000000007fe00000
+      => setenv bootargs "earlycon=sbi console=ttyS0,115200n8"
+      => booti 0x10000000 0xe000000:0x2000000 $fdtcontroladdr
+      Moving Image from 0x10000000 to 0x200000, end=0x1ec0000
+      ## Flattened Device Tree blob at 7f76bf60
+         Booting using the fdt blob at 0x7f76bf60
+      Working FDT set to 7f76bf60
+         Loading Ramdisk to 7c76b000, end 7e76b000 ... OK
+      ERROR: reserving fdt memory region failed (addr=0 size=40000 flags=2): -17
+      ERROR: reserving fdt memory region failed (addr=40000 size=40000 flags=2): -17
+         Loading Device Tree to 000000007c764000, end 000000007c76aebd ... OK
+      Working FDT set to 7c764000
+
+      Starting kernel ...
+
+      [    0.000000] Booting Linux on hartid 4
+      [    0.000000] Linux version 7.4.0-rc5-next-20261201 (tuxmake@tuxmake) (riscv64-linux-gnu-gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44) #1 SMP PREEMPT_DYNAMIC @179614
+      1591
+      [    0.000000] Machine model: Tenstorrent Atlantis development platform
+      [    0.000000] SBI specification v3.0 detected
+      [    0.000000] SBI implementation ID=0x1 Version=0x10008
+      [    0.000000] SBI TIME extension detected
+      [    0.000000] SBI IPI extension detected
+      [    0.000000] SBI RFENCE extension detected
+      [    0.000000] SBI DBCN extension detected
+      [    0.000000] SBI FWFT extension detected
+      [    0.000000] earlycon: sbi0 I/O:0x0 (options '')
+      [    0.000000] printk: legacy bootconsole [sbi0] enabled
+      [    0.000000] efi: UEFI not found.
+      [    0.000000] OF: reserved mem: 0x0000000000000000..0x000000000003ffff (256 KiB) nomap non-reusable mmode_resv0@0
+      [    0.000000] OF: reserved mem: 0x0000000000040000..0x000000000007ffff (256 KiB) nomap non-reusable mmode_resv1@40000
+      [    0.000000] SBI HSM extension detected
+      [    0.000000] riscv: base ISA extensions abcdfhimv
+      [    0.000000] riscv: ELF capabilities abcdfimv
+      [    0.000000] Queued spinlock using Ziccrse: enabled
+      [    0.000000] Zone ranges:
+      [    0.000000]   DMA32    [mem 0x0000000000000000-0x00000000ffffffff]
+      [    0.000000]   Normal   [mem 0x0000000100000000-0x00000001ffffffff]
+      [    0.000000] Movable zone start for each node
+      [    0.000000] Early memory node ranges
+      [    0.000000]   node   0: [mem 0x0000000000000000-0x000000000007ffff]
+      [    0.000000]   node   0: [mem 0x0000000000080000-0x000000007fffffff]
+      [    0.000000]   node   0: [mem 0x0000000180000000-0x00000001ffffffff]
+      [    0.000000] Initmem setup node 0 [mem 0x0000000000000000-0x00000001ffffffff]
+      [    0.000000] percpu: Embedded 31 pages/cpu s89048 r8192 d29736 u126976
+      [    0.000000] Kernel command line: earlycon=sbi console=ttyS0,115200n8
+      [    0.000000] random: crng init done
+      [    0.000000] printk: log buffer data + meta data: 131072 + 458752 = 589824 bytes
+      [    0.000000] Dentry cache hash table entries: 524288 (order: 10, 4194304 bytes, linear)
+      [    0.000000] Inode-cache hash table entries: 262144 (order: 9, 2097152 bytes, linear)
+      [    0.000000] software IO TLB: area num 8.
+      [    0.000000] software IO TLB: mapped [mem 0x0000000078764000-0x000000007c764000] (64MB)
+      [    0.000000] Built 1 zonelists, mobility grouping on.  Total pages: 1048576
+      [    0.000000] mem auto-init: stack:all(zero), heap alloc:off, heap free:off
+      [    0.000000] SLUB: HWalign=64, Order=0-3, MinObjects=0, CPUs=8, Nodes=1
+      [    0.000000] Dynamic Preempt: lazy
+      [    0.000000] rcu: Preemptible hierarchical RCU implementation.
+      [    0.000000] rcu:     RCU event tracing is enabled.
+      [    0.000000] rcu:     RCU restricting CPUs from NR_CPUS=256 to nr_cpu_ids=8.
+      [    0.000000] rcu:     RCU priority boosting: priority 1 delay 500 ms.
+      [    0.000000]  Trampoline variant of Tasks RCU enabled.
+      [    0.000000]  Tracing variant of Tasks RCU enabled.
+      [    0.000000] rcu: RCU calculated value of scheduler-enlistment delay is 25 jiffies.
+      [    0.000000] rcu: Adjusting geometry for rcu_fanout_leaf=16, nr_cpu_ids=8
+      [    0.000000] RCU Tasks: Setting shift to 3 and lim to 1 rcu_task_cb_adjust=1 rcu_task_cpu_ids=8.
+      [    0.000000] NR_IRQS: 64, nr_irqs: 64, preallocated irqs: 0
+      [    0.000000] riscv-intc: 64 local interrupts mapped using AIA
+      [    0.000000] riscv-imsic: interrupt-controller@a0000000: no parent irqs available
+      [    0.000000] riscv-imsic: interrupt-controller@a0000000: failed to setup state (error -22)
+      [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt-controller@a0000000 ((____ptrval____)), parent (____ptrval____)
+      [    0.000000] riscv-imsic: interrupt-controller@a4000000: providing IPIs using interrupt 1
+      [    0.000000] rcu: srcu_init: Setting srcu_struct sizes based on contention.
+      [    0.000000] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 7645041785100000 ns
+      [    0.000000] clocksource: riscv_clocksource: mask: 0xffffffffffffffff max_cycles: 0x171024e7e0, max_idle_ns: 440795205315 ns
+      [    0.000416] sched_clock: 64 bits at 100MHz, resolution 10ns, wraps every 4398046511100ns
+      [    0.002561] riscv-timer: Timer interrupt in S-mode is available via sstc extension
+      [    0.078735] Console: colour dummy device 80x25
+      [    0.096226] Calibrating delay loop (skipped), value calculated using timer frequency.. 200.00 BogoMIPS (lpj=400000)
+      [    0.099111] pid_max: default: 32768 minimum: 301
+      [    0.150137] Mount-cache hash table entries: 8192 (order: 4, 65536 bytes, linear)
+      [    0.152480] Mountpoint-cache hash table entries: 8192 (order: 4, 65536 bytes, linear)
+      [    0.223125] VFS: Finished mounting rootfs on nullfs
+      [    0.453548] riscv: ELF compat mode supported
+      [    0.469943] ASID allocator using 16 bits (65536 entries)
+      [    0.480091] rcu: Hierarchical SRCU implementation.
+      [    0.481200] rcu:     Max phase no-delay instances is 1000.
+      [    0.506823] Timer migration: 1 hierarchy levels; 8 children per group; 1 crossnode level
+      [    0.527894] EFI services will not be available.
+      [    0.536234] smp: Bringing up secondary CPUs ...
+      [    0.825428] smp: Brought up 1 node, 8 CPUs
+      [    0.890982] Memory: 3951908K/4194304K available (12521K kernel code, 5943K rwdata, 6144K rodata, 2522K init, 491K bss, 235856K reserved, 0K cma-reserved)
+      [    1.001904] devtmpfs: initialized
+      [    1.109845] posixtimers hash table entries: 4096 (order: 4, 65536 bytes, linear)
+      [    1.122979] futex hash table entries: 2048 (131072 bytes on 1 NUMA nodes, total 128 KiB, linear).
+      [    1.206205] DMI: not present or invalid.
+      [    1.228934] NET: Registered PF_NETLINK/PF_ROUTE protocol family
+      [    1.260199] DMA: preallocated 512 KiB GFP_KERNEL pool for atomic allocations
+      [    1.264830] DMA: preallocated 512 KiB GFP_KERNEL|GFP_DMA32 pool for atomic allocations
+      [    1.268491] audit: initializing netlink subsys (disabled)
+      [    1.284942] audit: type=2000 audit(1.076:1): state=initialized audit_enabled=0 res=1
+      [    1.304625] thermal_sys: Registered thermal governor 'step_wise'
+      [    1.309680] cpuidle: using governor menu
+      [    1.475231] HugeTLB: registered 64.0 KiB page size, pre-allocated 0 pages
+      [    1.479098] HugeTLB: 0 KiB vmemmap can be freed for a 64.0 KiB page
+      [    1.481141] HugeTLB: registered 2.00 MiB page size, pre-allocated 0 pages
+      [    1.483506] HugeTLB: 28 KiB vmemmap can be freed for a 2.00 MiB page
+      [    1.529626] ACPI: Interpreter disabled.
+      [    1.536551] iommu: Default domain type: Translated
+      [    1.537718] iommu: DMA domain TLB invalidation policy: strict mode
+      [    1.591312] SCSI subsystem initialized
+      [    1.612347] usbcore: registered new interface driver usbfs
+      [    1.616557] usbcore: registered new interface driver hub
+      [    1.619057] usbcore: registered new device driver usb
+      [    1.640157] Advanced Linux Sound Architecture Driver Initialized.
+      [    1.755643] vgaarb: loaded
+      [    1.791182] clocksource: Switched to clocksource riscv_clocksource
+      [    2.227526] pnp: PnP ACPI: disabled
+      [    2.243572] NET: Registered PF_INET protocol family
+      [    2.254868] IP idents hash table entries: 65536 (order: 7, 524288 bytes, linear)
+      [    2.363795] tcp_listen_portaddr_hash hash table entries: 2048 (order: 3, 32768 bytes, linear)
+      [    2.367826] Table-perturb hash table entries: 65536 (order: 6, 262144 bytes, linear)
+      [    2.370694] TCP established hash table entries: 32768 (order: 6, 262144 bytes, linear)
+      [    2.375176] TCP bind hash table entries: 32768 (order: 8, 1048576 bytes, linear)
+      [    2.390325] TCP: Hash tables configured (established 32768 bind 32768)
+      [    2.399753] UDP hash table entries: 2048 (order: 5, 131072 bytes, linear)
+      [    2.414454] NET: Registered PF_UNIX/PF_LOCAL protocol family
+      [    2.478976] RPC: Registered named UNIX socket transport module.
+      [    2.484566] RPC: Registered udp transport module.
+      [    2.486027] RPC: Registered tcp transport module.
+      [    2.487384] RPC: Registered tcp-with-tls transport module.
+      [    2.488594] RPC: Registered tcp NFSv4.1 backchannel transport module.
+      [    2.517100] cpu1: scalar unaligned word access speed is 6.41x byte access speed (fast)
+      [    2.516889] cpu3: scalar unaligned word access speed is 6.62x byte access speed (fast)
+      [    2.517298] cpu6: scalar unaligned word access speed is 6.52x byte access speed (fast)
+      [    2.516897] cpu4: scalar unaligned word access speed is 6.63x byte access speed (fast)
+      [    2.517517] cpu7: scalar unaligned word access speed is 9.99x byte access speed (fast)
+      [    2.517901] cpu0: scalar unaligned word access speed is 6.39x byte access speed (fast)
+      [    2.518181] cpu2: scalar unaligned word access speed is 6.29x byte access speed (fast)
+      [    2.519169] cpu5: scalar unaligned word access speed is 5.55x byte access speed (fast)
+      [    2.758236] cpu3: vector unaligned word access speed is 2.77x byte access speed (fast)
+      [    2.758152] cpu2: vector unaligned word access speed is 3.87x byte access speed (fast)
+      [    2.758374] cpu5: vector unaligned word access speed is 2.16x byte access speed (fast)
+      [    2.758199] cpu7: vector unaligned word access speed is 1.98x byte access speed (fast)
+      [    2.828120] cpu1: vector unaligned word access speed is 3.81x byte access speed (fast)
+      [    2.831778] cpu0: vector unaligned word access speed is 3.82x byte access speed (fast)
+      [    2.872411] cpu4: vector unaligned word access speed is 7.95x byte access speed (fast)
+      [    3.010061] cpu6: vector unaligned word access speed is 2.39x byte access speed (fast)
+      [    3.037093] PCI: CLS 0 bytes, default 64
+      [    3.089834] NET: Registered PF_INET6 protocol family
+      [    3.331802] Segment Routing with IPv6
+      [    3.339365] In-situ OAM (IOAM) with IPv6
+      [    3.425183] Unpacking initramfs...
+      [    3.441234] workingset: timestamp_bits=46 (anon: 41) max_order=20 bucket_order=0 (anon: 0)
+      [    3.521189] Key type nfs_keyring registered
+      [    3.545000] NFS: Registering the id_resolver key type
+      [    3.550594] Key type id_resolver registered
+      [    3.551905] Key type id_legacy registered
+      [    3.556173] nfs4filelayout_init: NFSv4 File Layout Driver Registering...
+      [    3.560679] nfs4flexfilelayout_init: NFSv4 Flexfile Layout Driver Registering...
+      [    3.587765] 9p: Installing v9fs 9p2000 file system support
+      [    3.615015] Block layer SCSI generic (bsg) driver version 0.4 loaded (major 244)
+      [    3.633917] io scheduler mq-deadline registered
+      [    3.635769] io scheduler kyber registered
+      [    3.640066] io scheduler bfq registered
+      [    3.691961] riscv-imsic: interrupt-controller@a0000000: fwnode mismatch
+      [    3.713732] riscv-imsic: interrupt-controller@a4000000:  hart-index-bits: 3,  guest-index-bits: 6
+      [    3.716188] riscv-imsic: interrupt-controller@a4000000: group-index-bits: 0, group-index-shift: 24
+      [    3.718928] riscv-imsic: interrupt-controller@a4000000: per-CPU IDs 255 at base address 0x00000000a4000000
+      [    3.722723] riscv-imsic: interrupt-controller@a4000000: total 2032 interrupts available
+      [    4.930363] Serial: 8250/16550 driver, 4 ports, IRQ sharing disabled
+      [    5.261883] loop: module loaded
+      [    5.327134] e1000e: Intel(R) PRO/1000 Network Driver
+      [    5.329651] e1000e: Copyright(c) 1999 - 2015 Intel Corporation.
+      [    5.356837] usbcore: registered new interface driver uas
+      [    5.360869] usbcore: registered new interface driver usb-storage
+      [    5.372319] mousedev: PS/2 mouse device common for all mice
+      [    5.409754] usbcore: registered new interface driver usbhid
+      [    5.411060] usbhid: USB HID core driver
+      [    5.421050] riscv-pmu-sbi: SBI PMU extension is available
+      [    5.428442] riscv-pmu-sbi: 16 firmware and 18 hardware counters
+      [    5.548478] NET: Registered PF_PACKET protocol family
+      [    5.555492] 9pnet: Installing 9P2000 support
+      [    5.560031] Key type dns_resolver registered
+      [    5.979143] riscv-aplic e8000000.interrupt-controller: 128 interrupts forwarded to MSI base 0x00000000a4000000
+      [    6.103400] printk: console [ttyS0] disabled
+      [    6.171375] d4110000.serial: ttyS0 MMIO32:0x00000000d4110000 (irq = 11, base_baud = 12515625) is a 16550A
+      [    6.203682] printk: console [ttyS0] enabled
+      [    6.203682] printk: console [ttyS0] enabled
+      [    6.216675] printk: legacy bootconsole [sbi0] disabled
+      [    6.216675] printk: legacy bootconsole [sbi0] disabled
+      [    8.542341] Freeing initrd memory: 32768K
+      [    9.118916] clk: Disabling unused clocks
+      [    9.123829] PM: genpd: Disabling unused power domains
+      [    9.124957] ALSA device list:
+      [    9.126888]   No soundcards found.
+      [    9.868885] Freeing unused kernel image (initmem) memory: 2520K
+      [    9.943918] Checked W+X mappings: passed, no W+X pages found
+      [    9.946092] Run /init as init process
+      Starting syslogd: OK
+      Starting klogd: OK
+      Running sysctl: OK
+      Populating /dev using udev: [   15.346762] udevd[122]: starting version 3.2.9
+      [   15.732336] udevd[122]: specified user 'tss' unknown
+      [   15.749843] udevd[122]: specified group 'tss' unknown
+      [   15.911172] udevd[123]: starting eudev-3.2.9
+      [   19.167177] platform cc000000.interrupt-controller: deferred probe pending: platform: supplier a0000000.interrupt-controller not ready
+      done
+      Saving random seed: OK
+      Starting network: OK
+      Starting dropbear sshd: OK
+      /bin/sh: can't access tty; job control turned off
+      / #
diff --git a/doc/board/tenstorrent/index.rst b/doc/board/tenstorrent/index.rst
new file mode 100644
index 00000000000..61a26311201
--- /dev/null
+++ b/doc/board/tenstorrent/index.rst
@@ -0,0 +1,9 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+Tenstorrent
+===========
+.. toctree::
+   :maxdepth: 1
+
+   atlantis-evb
+

-- 
2.43.0

