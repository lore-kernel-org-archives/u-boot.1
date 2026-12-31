Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8B9606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 09:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o1N/jZb0;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=GiXuxbj2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3571D6071B;
	Thu, 31 Dec 2026 09:02:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P6AoODsSw_eo; Thu, 31 Dec 2026 09:02:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 25385606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798707721;
	b=jF45A9SLE4LyiC6DSf2BBA3Tkiy6kTjakPEUXvAHUtdpKCwkkRgn6ekYyFugqg+YDZVR
	 zJLYhQsfwIumVoxAOShx1HmxrMqTm2qONFe4rYV4RVBSVR0mN5CQY7qQUR/2dfKsEaU87
	 QLf54Ay4knnwn+nBwtXm8YtoVE1SL6A1hSj2b5KP/MqyYRFYmvQTAYJZDacklQOtimzgJ
	 YtRcpkn6B6PYYffa/6bkucPyYyHR0TUsQA7jeHE5Jemb71wREWlToBgTiBGW4UJDGecGi
	 lsfK+s9aPXy0FWrXukTLIU6m04sIu3Y9Yzs73WJ5+rZCQSLTBHJ4bMaP60CvoA1t6MQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798707721;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EAcbSGYpWM4vhJfV6wcbUdDMieRGGq1Itv7lDOGg0o4=;
	b=Ssa89GiOFi7bVqjhHeXD4fCC2AAU9Sby8Umc43GSJXKZZgLGCF2FJ9NXY/hNroHJ5TYu
	 +OgHnGFteDs16UTVJGAwR6HjV/1+WoGJjMhIuU7j8ufeVAQAwJl3D5b1bwMpkLPw5OOAB
	 JIqfn4EtLfcpzWWWUn+eN7nrLxEBMo8229hW9zl7H8/STf+EEWi193Dz92XietzKqXPZl
	 rJ1s4AwK/PAahVaFNKSOdlPZbQQjSEUQ+G3fNDcrBEtr5s+x2pdKyQXVlaK/4nrNtt7TA
	 nfA0Q/rvVhWIiuPy46XjVC0Q5zbM8p/vpHLBiyoannjYQiMLAQeDTWVaFFQhi2MZ0Nw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798707721;
	bh=EAcbSGYpWM4vhJfV6wcbUdDMieRGGq1Itv7lDOGg0o4=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=o1N/jZb0m3KdHN0MxxKqk1BfhM6Xf5USb+fS2+wURRh2rIB7n4XBsVmhpeDOYvlRw
	 q5JIM7C5U3w6Oq07W0h6aKuuAMjEzbxbEHsoXxZEA6xT+UtngV4TMw6N8fqqE4odD1
	 zXHfcdHsS1WcqpnHp1/KrdI0YBUuxz9KDmcPISRm5Uo0pCgIZJbJFzNY/U68OmfvB3
	 SvFhdTqZK/uya4SrhzFSDUBrlBE9c2z6/2CilNkbaHz0NfGChnzra6b3bFzYkHqKCm
	 EuBFh3E5uhBu2ps+sfYPOCGJ2Nylwd5sd0CmhX+tlQHdE+DfQglHq4OAK2I00gUpn6
	 LM+l96V6fkl3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25385606EC;
	Thu, 31 Dec 2026 09:02:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D4DA3D9
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:02:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7E87080744
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:02:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id olcDQtBrNyx8 for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 09:01:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 61201806FC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.yuukf2ae1scnvd0=zwcepw9nl8ix=2y3tcs0c322cvv@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=GiXuxbj2
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 61201806FC
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 09:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798707717; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=EAcbSGYpWM4vhJfV6wcbUdDMieRGGq1Itv7lDOGg0o4=;
 b=GiXuxbj2Be02ZCoEGyLBpe/Fh7EykN0v0nDm6LXoJj19URCu5rigRxDiI+GNdp0QSZja0
 8TzfaPk2tNASoHg4mvZpuHsAUYHkHWk2vM1LiszDQl9KReiMmh0f1rwTxX/bNe1aSHMVCWH
 5FWGCZAsG01K7ejS1DKKWTkc+PML9nXn2upTRJIiNU7JNZJtec3F32uPj4MFlKH+szjlYdC
 6uk9iv0Ptzn6CmDPocTF0Q/4+cXZUjgRxehFkrlvhAjBDchsOqsc9QPC9WN0VLT1e6Rorw7
 o1VrsKnE9y98q3KeehH7wpM3awCFlfYPdNxIaL7tsOfZMrzwThqmuXVlNHBQ==
Received: from [10.145.253.50] (helo=[10.157.238.111])
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xjC2k-4o5NDgrkN13-bmST; Thu, 31 Dec 2026 09:01:54 +0000
From: Anshul Dalal <anshul@vominov.com>
Date: Thu, 31 Dec 2026 14:31:43 +0530
Subject: [PATCH] Makefile: make maybe-uninitialized exclusive to GCC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-compiler_fixes-v1-1-1d05064136d9@vominov.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQqDMBCE4avIPjeQjSDoVURKjFNdsSpZLQXx7
 qb28WP45yBFFChV2UERH1FZ5gR+ZBQGP/cw0iWTs65gl7MJy3uVCfH5ki/UoPS26MrA3jKlaI2
 4h9TUzd+6tyPC9nuh87wAOwS/B3IAAAA=
X-Change-ID: 20261231-compiler_fixes-e9a06d9c1a01
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Greg Malysa <malysagreg@gmail.com>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Josef Schlehofer <pepe.schlehofer@gmail.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Suraj Kakade <suraj.hanumantkakade@amd.com>, 
 Anshul Dalal <anshul@vominov.com>
X-Mailer: b4 0.15.2
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476sDhxGWcnt3
X-smtpcorp-track: 2hUvmArv-IoB.T4yeVcopZ9l1.0MdKGAD82AG
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When building with CONFIG_CC_OPTIMIZE_FOR_DEBUG, the Makefile appends
'-Wno-maybe-uninitialized' to the cflags for HOSTCC and target's CC.

However, this check is only supported on GCC and leads to build time
warning for an unknown option when using clang.

Signed-off-by: Anshul Dalal <anshul@vominov.com>
---
Encountered this error while doing a debug build for sandbox on clang, I
see that this was already addressed in the kernel commit 78a5255ffb6a
("Stop the ad-hoc games with -Wno-maybe-initialized").

Are there plans to sync with kernel's build system?
---
 Kconfig  |  3 +++
 Makefile | 12 ++++++------
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/Kconfig b/Kconfig
index 93b84a31b0d..57e1874acb9 100644
--- a/Kconfig
+++ b/Kconfig
@@ -97,6 +97,9 @@ config CLANG_VERSION
 	int
 	default $(shell,$(srctree)/scripts/clang-version.sh $(CC))
 
+config HOSTCC_IS_GCC
+	def_bool $(success,$(HOSTCC) --version | head -n 1 | grep -q gcc)
+
 choice
 	prompt "Optimization level"
 	default CC_OPTIMIZE_FOR_SIZE
diff --git a/Makefile b/Makefile
index fa244e2ff36..6fe7d74083f 100644
--- a/Makefile
+++ b/Makefile
@@ -915,9 +915,11 @@ KBUILD_CFLAGS	+= $(call cc-disable-warning, address-of-packed-member)
 ifdef CONFIG_CC_OPTIMIZE_FOR_DEBUG
 KBUILD_HOSTCFLAGS   := -Wall -Wstrict-prototypes -Og -g -fomit-frame-pointer \
 		$(HOST_LFS_CFLAGS) $(HOSTCFLAGS)
-# Avoid false positives -Wmaybe-uninitialized
+ifdef CONFIG_HOSTCC_IS_GCC
+# Avoid false positives -Wmaybe-uninitialized (only supported on GCC)
 # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=78394
 KBUILD_HOSTCFLAGS   += -Wno-maybe-uninitialized
+endif
 KBUILD_HOSTCXXFLAGS := -Og -g $(HOST_LFS_CFLAGS) $(HOSTCXXFLAGS)
 endif
 
@@ -933,17 +935,15 @@ ifdef CONFIG_CC_OPTIMIZE_FOR_SIZE
 KBUILD_CFLAGS	+= -Os
 else ifdef CONFIG_CC_OPTIMIZE_FOR_DEBUG
 KBUILD_CFLAGS  += -Og
-# Avoid false positives -Wmaybe-uninitialized
+ifdef CONFIG_CC_IS_GCC
+# Avoid false positives -Wmaybe-uninitialized (only supported on GCC)
 # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=78394
 KBUILD_CFLAGS  += -Wno-maybe-uninitialized
+endif
 else
 KBUILD_CFLAGS   += -O2
 endif
 
-ifdef CONFIG_CC_DISABLE_WARN_MAYBE_UNINITIALIZED
-KBUILD_CFLAGS   += -Wno-maybe-uninitialized
-endif
-
 # Tell gcc to never replace conditional load with a non-conditional one
 KBUILD_CFLAGS	+= $(call cc-option,--param=allow-store-data-races=0)
 

---
base-commit: 4e1287c78c94482dd492405e7cce71df8aeeafde
change-id: 20261231-compiler_fixes-e9a06d9c1a01

Best regards,
--  
Regards,

Anshul Dalal
Vominov Systems

