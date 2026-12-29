Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77DB606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 19:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iy9ah3Xe;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=BSRec2BL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6FD58403F0;
	Tue, 29 Dec 2026 19:54:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XsIkAfijB0ca; Tue, 29 Dec 2026 19:54:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 31A23404EC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798574074;
	b=WSSTvxcU+jecHJDvviOnCc00Lxv7pkRcVeJ767D/99GJEVW0aKDTIVhX3GBtXTjlofgp
	 8e5exVg9e1aNdR/q1zRPz7tBzcs1vRcfCNh+IFk3zUQnmemVx5vIefBPt9v+1NVQ25tkh
	 Z6XwvIVef100jVWEi6K9BSS2nbPpCzNmgsZAAzLeBSNHgU06m3PoSBJTvWiIzSCiwiekL
	 2uYoycrWTJiKRAW1A2rSsoxM9FVL4qWi9A2d8bS2vG5N2PIKOW5QXGr3Dt1XLjqh31ZtD
	 jaY0B+WuDMsv22HzPpWOqKm3qfRPQAU+IU5Zgq7eKAYDiKP8N4ORvOCveBZQgsf/eKw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798574074;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8ZFL3GH3trO63Scv7uk7ovy1+RcrQzsC4GBJR8RE5nA=;
	b=ofcDsFkUuA+ZGtGZFXRHSwNWF+vfqxv9fi7ErhT6SHK3tjIiPC4sRYxPsRjtdZg6YMeV
	 4F59plWFVUjF2Y2tPAwpYmbLvBcE0Gfr30SBWt25Kis+WE9IqdLY/hWOyu25HQrsnnF/I
	 QmywePENpB6koJbSTvaBCQUalqFdcQDShZd/M4wi+oK4cFeqR1q1oXhqHRqQ+Jn6Gz4Dx
	 kXFbGwjP1HOl5Cmq8GQB10vLYa80Wi3LHfMYq0jkd3DLNTmkd2P0FYS/Mv3v6orjkYmgz
	 5z4Zi8NZ7+2YCRJcEe7WHHNuCAQuPDGmaK3ZzrdWVI0AEN3rLz7YpPLTes7bz54F18w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798574074;
	bh=8ZFL3GH3trO63Scv7uk7ovy1+RcrQzsC4GBJR8RE5nA=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iy9ah3XeHxKy0XvqFBUKAmLKtM04NFGDI/5weTQy3Djy/j3UJU2NJ4V5R3ed8BfRT
	 y8NPo+7ts6LQczmpk2vRTYx1qsxoAwbBG8RQhXFqFpeT3BmNR7D0wUsVYbCzoBmFDV
	 iVeMSLlYlV/qnAJsz1BsaJk8b+FnTiQHWhP1vN1tH2HBi/3xG4lkHdOXq9yFwVkdLx
	 +3SkDei5y19qIGvd8OEAYJtXMz5nQt+BYVXBtps4K1UVjgteXlUpNI5RbbFG8/pnPq
	 +2duk2Q9I8YC2e1sfHKd7IF/29CrWsiqhJb+MYJA0gaC6Ujc2fIttt6WY3XzItfVXo
	 hYzThJQAgHNOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 31A23404EC;
	Tue, 29 Dec 2026 19:54:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 684BE43
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 65E4980994
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rls0tqiaH140 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 19:54:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 522EB80879
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=BSRec2BL
Received: from mail-oa1-x2a.google.com (mail-oa1-x2a.google.com
 [IPv6:2001:4860:4864:20::2a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 522EB80879
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:28 +0000 (UTC)
Received: by mail-oa1-x2a.google.com with SMTP id
 586e51a60fabf-483a66818edso3249856fac.0
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798574068; x=1799178868;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8ZFL3GH3trO63Scv7uk7ovy1+RcrQzsC4GBJR8RE5nA=;
 b=BSRec2BLQ/yU2jAFCvLq3hLHOiLhhxxYkkbSWiqPdsiWKPnT9kRaJm2meeUEoDvQMi
 nMfMsLIwK88ejRpUQmxzghLwAkOz0Mh+mGQEu7vT2PJ1qzKXEeKMoFZuYtc3u7KhDIM9
 ckl1Uayyfi9cS9XRM72eW+1uDESk7poPrbtWw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798574068; x=1799178868;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8ZFL3GH3trO63Scv7uk7ovy1+RcrQzsC4GBJR8RE5nA=;
 b=J2bps5Cv0lPxLgrR2576gi29ngT7EhG2bEqRv7W/JFvr9K82hY8csOae8Fe36vjIP8
 1zhyTbUWKFXe8hQQjSfBFWRMCofU4dLv/dVD61a4oHAKwIUADGiqypo6dDR0I3WMR0ex
 VzjYbSdneQzkqWWf/MAchqeUOFxJBTB9UPYRwI8DOXqDAalUSYSSX+KQxIm54Br9tngW
 1Jw/zj9YZKM9VSCZ/0L4Dvi6ff4UrmdkqKcOIAHEt+ZG+KA3WgdOavvJ+bARn249JLar
 p8/9OpY8WOsZmyUtiai0GTpBXvTlp9jVaQEW8HwWGXON9cFsCqQfqkbH+FUdR4rFO0Bb
 2p4g==
X-Gm-Message-State: AB4q+uFk7OfljpLvISi3Q0Du5z5NA+yW+Uht+/qBbv+mXZNjOTOXp6SW
 VlYNGu41mXY3iND/hX8U2hrXFC/GUevquxkLS5uDwhmau9GRNp7zwjLbSEy8Sg0j13Q+bWuO1oe
 R6VSundrU3g==
X-Gm-Gg: AZFdTZdfP7Hf0PXYldLIgePAzL9ZuBJGZXTmgQ0H1Nq6pmQvkc1izWkQcnHMFFPZqlH
 9di1t6YFtvpGH6+k/zEHvutG0TimriRpDj7YcLA/qxB7B5ACza1HsuF8anWvu+ft48azXXc+3e6
 r37hYBUDCjE8ON5xrQM6jvLCsMtkJoTyq48uKARtgFtU+5g3n0T6zSLWlh2jI+NWN7APDa0ZfJP
 izoGJOpaXiRZvBQ6D5SYi7NyGkaOzRxxceXAwDGtS28R257Zq31oYuQIf2Ui/KaqrjtT88Jm52C
 EVIH0TzVgkL85iPfK+20Md++GaHXY4d/bYy81kwq+pGAAflqv6cyxJa0IXzIUX6OflL/ZPy+z7a
 VxbIbdK/IlVn1roRSR8gMsih3Cq+vxRomldvg8VQGE7vzr/eWo2IhJDtcdlrGhtnTXb+NwnJlp/
 YNZk/Exgb00CcCxvubEQvxLNkESyR/mqZjZUzQGduGZNcmiPbB2sMfnafnPwLB/SM0i6wiJgmJP
 jy3BaQrMHqMsZWO87Gu8IxiUiXG04EYnyjcjaXZIXT4svysyc2fXGrWjQIByw2xdPXWwvlfLK6N
 smZm9GdH47qIXZyjTi8oB8aMf3Zwu8m+HQHPumkTCAyqAlgslRkV3X0xsCjN8q+AiDUzN7iImEd
 lO0KcdJ9gVhKpKdyhjqPigOZ/Z1qLNxJAdzIcrKZT39m+nb6eB4mJTSuOv148SF32dzlrLXVw4a
 +9YZN6FGBeKYM3os97nQx0WDO95dHb3z2YWlgghsnQq4VVKTZ2Jfu+LTj9UM63+PHIutoNrBDqA
 VIb
X-Received: by 2002:a05:6870:b3ea:b0:514:62c3:74b with SMTP id
 586e51a60fabf-51a76637505mr20388552fac.21.1798574067981; 
 Tue, 29 Dec 2026 11:54:27 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-521d45e3e31sm15730090fac.16.2026.12.29.11.54.27
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 11:54:27 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH 1/4] CI: Dockerfile: Pass the --quiet flag to wget
Date: Tue, 29 Dec 2026 13:49:23 -0600
Message-ID: <20261229195424.4023286-2-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229195424.4023286-1-trini@konsulko.com>
References: <20261229195424.4023286-1-trini@konsulko.com>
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we move to building our containers in CI, we start to care about
the amount of output the job makes as that gets logged and we don't want
to grow so large we stop logging the output. With commit cd99245fb363
("Dockerfile: Set SHELL to in turn set pipefail") and now catching
download failures as errors, we can safely pass --quiet to wget as the
live download output itself isn't very useful to us.

Signed-off-by: Tom Rini <trini@konsulko.com>
---
 tools/docker/Dockerfile | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/tools/docker/Dockerfile b/tools/docker/Dockerfile
index b394209013a0..4314568f561f 100644
--- a/tools/docker/Dockerfile
+++ b/tools/docker/Dockerfile
@@ -47,12 +47,12 @@ RUN if [ "$TARGETPLATFORM" = "linux/amd64" ]; then HOSTARCH=x86_64; else HOSTARC
 	\
 	) | while read url; do \
 		# Read the URL and unpack it into /opt
-		wget --retry-connrefused -O - $url | tar -C /opt -xJ; \
+		wget --quiet --retry-connrefused -O - $url | tar -C /opt -xJ; \
 	done
 
 # Manually install other toolchains
 RUN if [ "$TARGETPLATFORM" = "linux/amd64" ]; then \
-		wget -O - https://github.com/foss-xtensa/toolchain/releases/download/2020.07/x86_64-2020.07-xtensa-dc233c-elf.tar.gz | tar -C /opt -xz; \
+		wget --quiet -O - https://github.com/foss-xtensa/toolchain/releases/download/2020.07/x86_64-2020.07-xtensa-dc233c-elf.tar.gz | tar -C /opt -xz; \
 	fi
 
 # Add LLVM repository
@@ -161,7 +161,7 @@ RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
 
 # Build GRUB UEFI targets for ARM & RISC-V, 32-bit and 64-bit, and LoongArch
 # 64-bit
-RUN wget --retry-connrefused -O - https://gitlab.freedesktop.org/api/v4/projects/26558/packages/generic/source-assets/grub-2.16/grub-2.16.tar.xz | tar -C /tmp -xJ && \
+RUN wget --quiet --retry-connrefused -O - https://gitlab.freedesktop.org/api/v4/projects/26558/packages/generic/source-assets/grub-2.16/grub-2.16.tar.xz | tar -C /tmp -xJ && \
 	cd /tmp/grub-2.16 && \
 	mkdir -p /opt/grub && \
 	./configure --target=aarch64 --with-platform=efi \
@@ -243,7 +243,7 @@ RUN wget --retry-connrefused -O - https://gitlab.freedesktop.org/api/v4/projects
 	grub-core normal echo lsefimmap lsefi lsefisystab efinet tftp minicmd && \
 	rm -rf /tmp/grub-2.16
 
-RUN wget --retry-connrefused -O - https://download.qemu.org/qemu-10.1.2.tar.xz | tar -C /tmp -xJ && \
+RUN wget --quiet --retry-connrefused -O - https://download.qemu.org/qemu-10.1.2.tar.xz | tar -C /tmp -xJ && \
 	cd /tmp/qemu-10.1.2 && \
 	./configure --prefix=/opt/qemu --target-list="aarch64-softmmu,arm-softmmu,i386-softmmu,loongarch64-softmmu,m68k-softmmu,mips-softmmu,mips64-softmmu,mips64el-softmmu,mipsel-softmmu,ppc-softmmu,riscv32-softmmu,riscv64-softmmu,sh4-softmmu,x86_64-softmmu,xtensa-softmmu" && \
 	make -j$(nproc) all install && \
@@ -304,10 +304,10 @@ RUN git clone --depth=1 https://git.trustedfirmware.org/TF-A/trusted-firmware-a.
 	rm -rf /tmp/tf-a
 
 # Download the Arm Architecture FVP platform. This file is double compressed.
-RUN wget -O - https://developer.arm.com/-/cdn-downloads/permalink/FVPs-Architecture/FM-11.28/FVP_Base_RevC-2xAEMvA_11.28_23_Linux64.tgz | gunzip -dc | tar -C /opt -x
+RUN wget --quiet -O - https://developer.arm.com/-/cdn-downloads/permalink/FVPs-Architecture/FM-11.28/FVP_Base_RevC-2xAEMvA_11.28_23_Linux64.tgz | gunzip -dc | tar -C /opt -x
 
 # Build genimage (required by some targets to generate disk images)
-RUN wget -O - https://github.com/pengutronix/genimage/releases/download/v14/genimage-14.tar.xz | tar -C /tmp -xJ && \
+RUN wget --quiet -O - https://github.com/pengutronix/genimage/releases/download/v14/genimage-14.tar.xz | tar -C /tmp -xJ && \
 	cd /tmp/genimage-14 && \
 	./configure && \
 	make -j$(nproc) && \
@@ -334,7 +334,7 @@ RUN git clone https://github.com/stefanberger/swtpm /tmp/swtpm -b v0.10.1 && \
 	rm -rf /tmp/swtpm
 
 # Build coreboot
-RUN wget -O - https://coreboot.org/releases/coreboot-25.03.tar.xz | tar -C /tmp -xJ && \
+RUN wget --quiet -O - https://coreboot.org/releases/coreboot-25.03.tar.xz | tar -C /tmp -xJ && \
     cd /tmp/coreboot-25.03 && \
     make BUILDGCC_OPTIONS="--mirror" crossgcc-i386 CPUS=$(nproc) && \
     make -C payloads/coreinfo olddefconfig && \
-- 
2.43.0

