Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FFB606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yRfnVoIk;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=lop7swFg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E10A940B44;
	Wed, 23 Dec 2026 23:31:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HcSbNSrKJazU; Wed, 23 Dec 2026 23:31:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CFB8F40640
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798068694;
	b=EN8NkiwjHRBUp7QTa50Os2PRr69GvJ+VTF9pHg0uJ7OhuDforKSPBj/SoEJ8S63PmkV0
	 oHEgaktONXOIuCAaB7at+kbZBzpUUWQBDPKvTGc5KixjDgHCbhIp7Wg1pZnVTrkDHp7Op
	 WPo8CO91nhBjUgcbgj03k3YELGatLwrrRMon7VuHpeA6/mENhwqGBLLnD5oglZQQWyr4m
	 5im9nYsgdsml0WmnhIyLqBAR95f11pTDEz2qq/WdL1R/nCGl7x+IsEKSA5yNBnFLM72Gm
	 9SIk5B5whXH/Uo93NacaoLLtUXnpqek8bFkQ2Gl6flE+VZGqRy/GbgsHNvZ/h0rKbZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798068694;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aPHRbaL31HcHKz0o0KhDOzESECXHmJnt67pYi1FDVpA=;
	b=gcWNmuFLlqLKNQP7io5APW9TogK2A+7kFePyFWAQggw16WH83QPCfvcGPCrudrC1VBmo
	 ygMCkPN+LTNMkbOYj7teqYhSo0cIOs3vfMcy7ZxyhLn6E4IpxWV0eCfF/2a8NMny1K55n
	 sE6rJ5PFLdADx/OSprTVbOXlPEiWUf4Q0Co7PIXOsvbnXukiMYS/vGB9gPHmTgJ42ueBR
	 /i7ayu2yShg8IEyESlv2MjtQ7guSGry1wbVvpZQQT0FRMC7qFJW9l55dy2HY7XJa7GcIO
	 KutjwB7LhOwwkUG8muJSmz+fdpxSRiRYyATT+BKGGQfuB1H5p6PGzr3nawv61VOK3YA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798068693;
	bh=aPHRbaL31HcHKz0o0KhDOzESECXHmJnt67pYi1FDVpA=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yRfnVoIkj8ldMNX/Z0UAYnJXZeeTqi7ZAToc9UA/VLFjqx9rKPVNLs9y4bbLCUtw8
	 I+yiDd48Ou71+6dnu0n4V+jdmizFV7f/6GQF4OVk6bnLMa/D5B45xjY1w+Vv6lxVJa
	 GR+Hoouxo1NfzvupXfiv9SOlr3RJXi27ed+4f0ruAQPiATiubCnMKex1eDuSMH6xtO
	 tW59KE+/tNezZ4UN4VTt3Mq7zFQCJsAcqJg5guFTuWksA8AADftEKlJ0aFY4NQJSwz
	 zvR5PzCUgH2FMXaUG8wmV6LcJpgAKxqTlP2Rf952/AVsFY+APKYuUDgRFlEvuKfhVA
	 p9VnMpkI5++pA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CFB8F40640;
	Wed, 23 Dec 2026 23:31:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7871F3C4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:31:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 698A2400FF
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:31:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U0cjbBZolvkE for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:31:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 580BB4008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=lop7swFg
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com
 [IPv6:2607:f8b0:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 580BB4008F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:31:28 +0000 (UTC)
Received: by mail-ot1-x330.google.com with SMTP id
 46e09a7af769-8661bde0190so1570777a34.0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:31:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798068688; x=1798673488;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=aPHRbaL31HcHKz0o0KhDOzESECXHmJnt67pYi1FDVpA=;
 b=lop7swFgEOOXDyLmQmkCt8A7CCBBTyaWB3bZRJcAp24Ro7z4SU3ZqIoOJxuOLpREVp
 bpfKDK7PWnXuNOxEKQ9DOJbA3g45zhDChYnxSQV532ZdZ5QVAAobJ7js0eiCEIhXuy82
 99/c+qJ7GNmoJiaPeydHbCQ6We+kH4jUtfVvM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798068688; x=1798673488;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=aPHRbaL31HcHKz0o0KhDOzESECXHmJnt67pYi1FDVpA=;
 b=QdNwAuJ8wG9Fbc4I1VqHCnyza4aQr4lwH+XxY+nMJCvxHb3vs6hNzK0wecHd2kJGmO
 RhmtUJfiSbevCq+2I7UJ+8CbzQFoCuFCCtLhblfBYbvUTYvis0BHWp8fBqfbDX7mctnZ
 V0YkU4/V4FPCrSg5ZAIcf1ySe9j28Dyu9+CeP/uISx3yD1KuZxCrKeFMHHM+ORznEQLp
 PjIWCky3le7O3myEBcTVtM7HmPHfpelgL6AyaBEyyK1RRmQewZTkMs7/cg9QPH/D9o8r
 5QcMyETm/Xrw3f9NZ1w8e3TO5LJMn/xDYL0Ul8Rue0otXgSejc9wLAdwE0pUZ8PHiGoX
 RHZQ==
X-Gm-Message-State: AB4q+uHDbj6DCJyVyKR6DW4gvtJYvnEVodvNv9U6FFa0tUluC4DM2BWG
 37WPylPzNYFIcjoO4OkGNQeYyUbwkB4w11i0WKruH3BJOqls6lLdiiEaDnY5SwGLgy4y5CzCilw
 lzYbL3rsjlw==
X-Gm-Gg: AZFdTZcxNKRcxz7hAxr5OwjMaRsw4pksAA4GmcOqRnw1H7MdcfdJpBZ/+QLMkkNeynC
 xLIlyDtHFRzHDapjJ9Hxi3rhb6k9JuL2tIDKw9RdKYjR/k42mXZvOjRUHM+NlW4NfNas2MWrV6c
 AmdiQFhzmtoNtN65hNDo4FLKAelrNFbMuY3qfGJVIKe6PFmHBOaP1Mkj66c5k0r2SR4Pm88JbHH
 oLqUp3D/6bHFYHrHh0D/gI6/Tnq9xXO2J0f8kH4jIbNWeekFeJ5PylX3srIfMIYYmLqTPP8eYXI
 ZRtoR49B1P8+1+VROKbpVHQ3fGMxvG7twJCirnjvJEPALokZmnk6kCEC7ZeqiBcWVcEAN6IdsQS
 LVRKA7VD8vFZYNmkwi6FdexVcHmfPW6lem33dqU25L5kY8zWbLEd1Tw4SH3YJLY7vjRBZYzIXtK
 eW/jzEki954FKK7JScbE42wOom8BXIboWwaiPcvo8OUgFTHiEerHS+xiFHEfsSbjeyqDpEudD/s
 fISrLv2QJI+mkl9pKXBsW9zXN7MV5Gbr2XcPqE76KdbBEOR32xDHz9TTTq8qTXV0E3PjQCxVsBO
 /AqwJeHypbSNO25G9rh6mUlxI0cuUB1JKAUDmEAti3Hl93Q5kL+l4AbADy5BFd7pIJJ3XKToEmg
 cFBpE2K3aN3g7yJPYrhfryljvZdIDmAtMssI4vqkaudi8fcUyg8UsXXjLwxSRsaml0MWzaRUpAz
 firib/sxMgwN+a6A35Dik2OV7LAJOLZ0NHAbekmFjY14npE580w8i+eeUMDCigKgZjg1LG+PUXg
 FHIzw==
X-Received: by 2002:a05:6830:4388:b0:863:959c:79a0 with SMTP id
 46e09a7af769-86683ee3590mr6607621a34.3.1798068688090; 
 Wed, 23 Dec 2026 15:31:28 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664cfffe76sm16191380a34.3.2026.12.23.15.31.27
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 15:31:27 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH 2/2] CI: Dockerfile: Switch to building qemu from a tarball
Date: Wed, 23 Dec 2026 17:29:25 -0600
Message-ID: <20261223233122.1634052-3-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223233122.1634052-1-trini@konsulko.com>
References: <20261223233122.1634052-1-trini@konsulko.com>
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To be nicer to other projects git infrastructure, grab QEMU from their
official tarball release location rather than a git clone. This also
lets us not need to bootstrap and in turn drop another git clone during
build.

Signed-off-by: Tom Rini <trini@konsulko.com>
---
 tools/docker/Dockerfile | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/tools/docker/Dockerfile b/tools/docker/Dockerfile
index 9986a1bfa281..b394209013a0 100644
--- a/tools/docker/Dockerfile
+++ b/tools/docker/Dockerfile
@@ -243,15 +243,11 @@ RUN wget --retry-connrefused -O - https://gitlab.freedesktop.org/api/v4/projects
 	grub-core normal echo lsefimmap lsefi lsefisystab efinet tftp minicmd && \
 	rm -rf /tmp/grub-2.16
 
-RUN git clone --depth 1 -b v10.1.2 \
-	https://gitlab.com/qemu-project/qemu.git /tmp/qemu && \
-	cd /tmp/qemu && \
-	# config user.name and user.email to make 'git am' happy
-	git config user.name u-boot && \
-	git config user.email u-boot@denx.de && \
+RUN wget --retry-connrefused -O - https://download.qemu.org/qemu-10.1.2.tar.xz | tar -C /tmp -xJ && \
+	cd /tmp/qemu-10.1.2 && \
 	./configure --prefix=/opt/qemu --target-list="aarch64-softmmu,arm-softmmu,i386-softmmu,loongarch64-softmmu,m68k-softmmu,mips-softmmu,mips64-softmmu,mips64el-softmmu,mipsel-softmmu,ppc-softmmu,riscv32-softmmu,riscv64-softmmu,sh4-softmmu,x86_64-softmmu,xtensa-softmmu" && \
 	make -j$(nproc) all install && \
-	rm -rf /tmp/qemu
+	rm -rf /tmp/qemu-10.1.2
 
 # Build OP-TEE for qemu_arm64
 RUN git clone --depth=1 https://github.com/OP-TEE/optee_os.git /tmp/optee_os \
-- 
2.43.0

