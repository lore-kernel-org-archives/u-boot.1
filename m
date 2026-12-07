Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8BC3606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 19:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TkA19b3c;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=DwhdNH5n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A51D280EE8;
	Mon,  7 Dec 2026 19:05:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MDPKe9zWOkOo; Mon,  7 Dec 2026 19:05:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 99A2D80EBE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796670337;
	b=QG+SgpxPogGex2kSU/PmI/DbOEPW64kiHYQiJjQJwku7GdK6Jssa6DaFHFENz1fGYM4b
	 /+JSndmWgrjX8EWyBzRMcpJi7wWIa1VuBEjxQICGOzA/8C38bseRXzizxhd9jfZYaJ7SZ
	 TzBftxnyXvD4soRHmMlRKbbV+sCdXOEaC3Y4JkjWgPH125wvThwv3nqNCA1SPY+Qbcyps
	 NMU1DbYD6Img5/ODtD9WS7KMU8RjfWVbmA6rh2+8lbsLUvRpkTfL9RGFYaRhPj4JqWpdb
	 gYrENM6dfMgKe095bsWtUB0NVCe1MPCOYQh2ZV5BvE+256TMdJU2BXCMwYqebMBp+Dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796670337;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-ZohoMailClient:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zXiOinFk0fX14BJCmT/WyQt+M6p9GGQVVF+eZBg5AwY=;
	b=GX8+5d1XMOh1kPHeVqFXIMaOjzAKjlEza9DHUmHMLZP8/nURWMAj0IuEtr8/ro3DA0qY
	 mfmWU1UJoKgvB2ZYfWUy9AO2bvoEFDsIgB7elhDNCwMmMCcNLJRZQlIed9VqbzXsQ4NuE
	 Z0AlpNLVZMwlrU+b6KY4RiKVNVfC048M0zg1+2halFUwjcYIl7jS+8Q64Kym4XB+3i78i
	 oA5L3rJ99vIDrpGDYL4tNZYs78M4Wx2urg3pOxbj9oxhuFX7TY4Q+zg7mXV1GJ6s9GUpZ
	 RjAFLHtzA42VTyDbKA5JxImy5iSEtXBPh3Wc1+ZYoXkC0t1NgtFEYgI5nc2SRqq16EQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796670337;
	bh=zXiOinFk0fX14BJCmT/WyQt+M6p9GGQVVF+eZBg5AwY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TkA19b3c/qZ5DVNNDYEAjunvTderS8gbZY63V1QY4r+7IxdBHC0OHE8zF7OF7gLvU
	 W+gpS2FCwFT6rfv8WTJbCyDy7m6Ucq1yMqme9Stcvoj9JYrU5kZm3Dn/2QNgoolqll
	 wymDQRFlOSTnrcTpkKi6zXgDKQqQ96w0PBuz6/59a9DPc62m0nqDkMq/vLDCyU9Uev
	 yU7Gt3FYy9LUnPfXEvGHMvqLGfD504+Aqh7Mn32oEOcLPmxbQRgofUB+eNEQJXd+XJ
	 4JixRdafAmgFMyCP6ddd49QTmPnu27nJ0tKVEYTwGnqxKmXIpww3bkYo77503P/ZDX
	 TSn8Vu3jfeI3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 99A2D80EBE;
	Mon,  7 Dec 2026 19:05:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A3ABB372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 19:05:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A146A605F5
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 19:05:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y_yijrwU1Lsk for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 19:05:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 902AE605D6
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc
 header.a=rsa-sha256 header.s=zmail header.b=DwhdNH5n
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 902AE605D6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 19:05:34 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=DwhdNH5nOcUpwvfVAg1b1EBt4mfLjcIxDD8MfO3p0HKlvA7Y0bcPyExH+fVq4YDgocurJNhE+bs6SibTZWQEPs0AudLCHQc0JPTZwFFp8qkV+mMKwgnVaPCGARqugEoz1xzEmE1kpZ8m6EZ0zOqbtXRnY/HCaT5jpG9vIt7Fdjc=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=zXiOinFk0fX14BJCmT/WyQt+M6p9GGQVVF+eZBg5AwY=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796670327039594.0504412347154;
 Mon, 7 Dec 2026 11:05:27 -0800 (PST)
From: Yao Zi <me@ziyao.cc>
To: Jiaxun Yang <jiaxun.yang@flygoat.com>, Yao Zi <me@ziyao.cc>,
 Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
Subject: [PATCH 0/3] LoongArch cache support
Date: Mon,  7 Dec 2026 19:04:07 +0000
Message-ID: <20261207190410.861346-1-me@ziyao.cc>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series makes our LoongArch port utilize caches correctly.

The attributes of memory access could be determined in three different
ways on LoongArch,

1. DACM/DACF fields in the CRMD CSR, which defines attributes for
   instruction fetching and other memory accesses, respectively, when
   paging is disabled.
2. Direct mapping windows (DMW), which creates an aligned, continuous
   256TiB region in the virtual address space when paging is enabled.
   There are four DMWs defined for LoongArch.
3. TLB entries filled by software in exception handler, similar to MIPS
   Of course only available with paging turned on.

We don't want IO accesses to be cached, but they can't be distinguished
with main memory ones with option 1.

Option 2 is simple, but U-Boot's memory layout would be hard to deal
with, since DMWs can only be set to 256TiB boundary. With option 2, we
are limited to at most 4 mappings, which might be an issue with many
main memory banks, or when introducing MMU_PGPROT support in the future.

This series introduces a simple TLB refill exception handler, which
fills 1:1 mappings with cacheability determined by whether the address
belongs to gd->dram[], and modifies dcache_*() helpers to utilize the
mechanism. The handler can be probably re-used when introducing
MMU_PGPROT support in the future.

I've verified the changes on a LS2K0300 board with some downstream
platform-specific changes[1]. It booted fine, and loaded files through
tftp at 12.5MB/s, comparing to 1.2MB/s when cache is disabled.

This depends on v8 of the LoongArch initial support series[2] to apply,
and has passed the Azure CI[3] with the Docker image replaced by the
one built by myself.

Thanks for your time and review!

[1]: https://github.com/ziyao233/u-boot/tree/2k0300/demo-v2
[2]: https://lore.kernel.org/u-boot/20261207180800.860744-1-me@ziyao.cc/
[3]: https://github.com/u-boot/u-boot/pull/1096

Yao Zi (3):
  LoongArch: cache: Support enabling D-cache
  common: board_r: Run initr_caches() for LoongArch
  doc: arch: LoongArch: Add a note for D-cache support

 arch/loongarch/cpu/Makefile            |  2 +-
 arch/loongarch/cpu/generic/cpu.c       |  3 +-
 arch/loongarch/cpu/tlbex.S             | 26 +++++++++
 arch/loongarch/include/asm/loongarch.h |  6 ++
 arch/loongarch/include/asm/tlb.h       | 25 +++++++++
 arch/loongarch/lib/cache.c             | 78 +++++++++++++++++++++-----
 common/board_r.c                       |  5 +-
 doc/arch/loongarch.rst                 |  5 ++
 8 files changed, 133 insertions(+), 17 deletions(-)
 create mode 100644 arch/loongarch/cpu/tlbex.S


base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
prerequisite-patch-id: 3023d6ed4b7edfeb64942f4338573e20909b6350
prerequisite-patch-id: 4250cfa64a3a9e263d08d7a92e49ceb618375db7
prerequisite-patch-id: c83852f233c7b51b23c58bcbb7a2a9834a615641
prerequisite-patch-id: e8784b21f50296154164291640c0ca48e0efb4b0
prerequisite-patch-id: de87e85739a76c6336da832b6af5c5cb7edeff0a
prerequisite-patch-id: 2dbaa5c83945410e209da36123b2b0abf954687b
prerequisite-patch-id: 397c62612c6a90881ad2e7008bdcdb5012c6f06d
prerequisite-patch-id: ed84f3a27ee7cebbd2e5feba4ce6d7f4384573ae
prerequisite-patch-id: 6a1efa933ef91a67c7534d0dcfde08461acbeef2
prerequisite-patch-id: 5085f982d0f0138937d11815af78bfe927905679
prerequisite-patch-id: 6fcb650cb790ba101b4f9be89701296ac9e2afad
prerequisite-patch-id: 41204b637d936c57628272fe2ff8efc874b0cb27
prerequisite-patch-id: 1f420d097bbed8796d897f5ef9a5a6f8bfbf84c5
prerequisite-patch-id: 088b5e17c7057cc77fc9f72573e8ed7e8bdb26ca
prerequisite-patch-id: 441871fdb6552a684888c317a82f447ae6326dd7
prerequisite-patch-id: 18cf3fbe6edefb909d35e34da5ace7f0ce0797b4
prerequisite-patch-id: aca3251428588883876961548eeca15aff9a906d
prerequisite-patch-id: a5dbad78fa279b6bc9d93e5bfe1a99423c39ea25
prerequisite-patch-id: c5498165ebdab186adcacf99aaf13e724bb1a08a
prerequisite-patch-id: 2963967adfcea9b5baa534efd06840e62d5301d4
-- 
2.56.0

