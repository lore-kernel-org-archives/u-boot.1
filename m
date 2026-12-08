Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA874606A330
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 02:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zkm8FV4G;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b8HEVHq4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 34FDE4059C;
	Wed,  9 Dec 2026 02:17:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WGVk528WUBsA; Wed,  9 Dec 2026 02:17:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D33C2405A9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796782658;
	b=UIq0z0sb3J0dGkMUnjDV9Kv+v9geo+IrTc79kshmeg60CwTK8HCzleu5/7eEG+SQ6+fB
	 hu0mw3MT8Qf0/TsYlEznhgMM1oSXlgYZggsNyCX57RGV1qIzzUkSysmrbw2Xcqdw099lx
	 q8LiCq69+DaCEaG/Qwuw5LMsb3zo/rAWCwUR2/b6yyaUHEikIHxvhyBWAF/ELKr56Y+o1
	 NFKghhNMkL5RXt63GXnJPpgAAdGc1ery2J/cCLrrnCw9mFoH/I+dvpQoBQN/5BLfhZrXv
	 +qWY0d+q+O0muBBNlkBZqHFczivxhxPXV/vIRMf0KYBt7ZJ3DZzLAd2sYd49AXeaQDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782658;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:
	 X-Migadu-Flow:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8CfeGHdNs486aqifMeTiGunX6vWfcCKKczZTF1waw3Q=;
	b=GVDwwiuYBJs6abx+99aENsCvPPbdSPXS4Ef2qSjfuzbPO4ADd6u4NDCmsOnUolxNjSuU
	 VgOEAQWsxyAAbj6nFBMWfTrm4uSoRKz3Leualpnj4aGI4l3kJHYGCmZ8vXfucoMU1z9Lx
	 hsmNct8sRALACIvZ0zTM00J58TMLSZHvLtKVcr/IFHa6hcPULMi9f7o61Wjj1emvtJL3v
	 e+ZVYSHRcHn3ntaHRg0cD3b2Y9EoaGJTfh4IuikXM/Ozs8sM1ILtD2cF52/K6otcLgn90
	 LX5nKqhT3MlSNlbVSIOlscR0tvqxfzu81U516xLS9d+kLTIcNIMnLuSnC+o0p+SypvA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796782658;
	bh=8CfeGHdNs486aqifMeTiGunX6vWfcCKKczZTF1waw3Q=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=zkm8FV4G2SJ8ngihLWt3EauuizdganfbXGSLXVwjgTT82fE045icIs60go4my2bln
	 OhDZNuoFyaXB+t5dkrXk783NlpYjbwZ+YN5H65/NME3hP5sA4yONLhl2xi7g+dYF+S
	 k3frsvAVStTUXBa3nSjwgDe8QCD0FHSxOCP6ih+GY/Zj/uPTYpUItSv90yR9mp/O2N
	 B2HP3tc0mSV8pvHpWQUMTo8121oVFPrVgFERFiZGjIQOzz4kHULnbyl9N+sAwgzoa0
	 W4OZ0/cAhFrlbHK5JYz3YKrwQs+A8wCOZk+eZnMcfriXbglehHcQUTujKlA1isZcRm
	 x/CCxseFlzBIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D33C2405A9;
	Wed,  9 Dec 2026 02:17:37 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 10A2B1C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EAE00606CA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rhkhrwqS4wK1 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:03:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F073160698
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::74"
X-Greylist: delayed 64 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 08 Dec 2026 15:03:11 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=b8HEVHq4
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::74; helo=mta1.migadu.com;
 envelope-from=peng.fan@linux.dev; receiver=<UNKNOWN> 
Received: from mta1.migadu.com (out-116.mta1.migadu.com
 [IPv6:2001:41d0:203:375::74])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F073160698
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:03:11 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=FMOW0XCmdHuPAoxXzB6NFPiy8NpW9screuILLYNlYc4=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796742187; v=1; x=1797346987;
 b=b8HEVHq47Zc5Hq5DTlANO3WquROZWaSp9QFMGo8fbiwkiD/vMZgANb2nlpfFBAm+Tjq2ks6i
 M9ih/ZWEnDAhDGKa8DcutgV4+7bpjkqzRsCfE3xYgfsE8X6gQkKTztXjPtaHjArYpYm6n2X0uPs
 M/cSQuhsMy9mhMWiuK74SgEw=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by smtp.migadu.com with ESMTPS id 364859db0aa88433;
 Tue, 08 Dec 2026 15:02:03 +0000
X-Mizu-Trace-ID: 364859db0aa88433
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Subject: [PATCH 0/5] linux: import cleanup helpers and use them in NVMe
Date: Tue, 08 Dec 2026 23:01:49 +0800
Message-Id: <20261208-cleanup-api-v1-0-564d6afd34d8@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwML3eSc1MS80gLdxIJMXbNUy2RTM2PTNANLAyWgjoKi1LTMCrBp0bG
 1tQApm+1aXQAAAA==
X-Change-ID: 20261208-cleanup-api-6e9c5635f090
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Bin Meng <bmeng.cn@gmail.com>, 
 Torsten Duwe <duwe@suse.de>, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3
X-Mailman-Approved-At: Wed, 09 Dec 2026 02:17:34 +0000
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patchset imports the scope-based cleanup infrastructure from Linux
v7.4-rc6 and starts using it in the NVMe driver. Cleanup helpers let a
resource release action be declared next to the resource, with the
compiler running it on every return path. This removes duplicated
cleanup code and goto-based error unwinding, and makes it harder to leak
resources when a new error path is added.

Patch 1 is a close import of the Linux infrastructure: __free(),
no_free_ptr(), return_ptr(), DEFINE_FREE(), CLASS(), DEFINE_CLASS(),
guard(), scoped_guard(), ACQUIRE() and the lock guard helpers. The
import is kept as close to upstream as possible. The only adaptations
are for U-Boot's header layout and compiler support:

Patch 2 adds __free(free) and __free(kfree) guards. U-Boot's malloc()
family is released with free(), while the kmalloc() family is released
with kfree(), so drivers can use the guard matching their allocator.

Patches 3-5 convert the NVMe driver:

- free the identify buffers with __free(free);
- simplify nvme_alloc_queue() and transfer the queue buffers with
  no_free_ptr();
- manage the controller resources in nvme_init() with a cleanup helper.
  Besides simplifying the error paths, this fixes leaks of the admin and
  I/O queues, the PRP pool and dev->queues that existed on some probe
  failure paths.

The helpers only rely on __attribute__((cleanup)) and __auto_type,
which are already supported by U-Boot's compiler floor, so no compiler
version bump is required.

The import patch is intentionally a near-verbatim copy of the Linux code and
retains its upstream style.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Peng Fan (5):
      linux: import cleanup helpers from Linux v7.4-rc6
      linux: add cleanup guards for malloc() and kmalloc()
      nvme: free identify buffers with cleanup helpers
      nvme: simplify nvme_alloc_queue() error paths
      nvme: simplify nvme_init() error paths

 drivers/nvme/nvme.c                       | 157 ++++----
 drivers/nvme/nvme.h                       |   1 +
 drivers/nvme/nvme_show.c                  |  34 +-
 include/linux/args.h                      |  28 ++
 include/linux/cleanup.h                   | 586 ++++++++++++++++++++++++++++++
 include/linux/cleanup_mem.h               |  18 +
 include/linux/compiler-context-analysis.h | 482 ++++++++++++++++++++++++
 include/linux/compiler_attributes.h       |  15 +
 include/linux/compiler_types.h            |  25 +-
 include/linux/stddef.h                    |   9 +
 10 files changed, 1240 insertions(+), 115 deletions(-)
---
base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
change-id: 20261208-cleanup-api-6e9c5635f090

Best regards,
-- 
Peng Fan <peng.fan@nxp.com>

