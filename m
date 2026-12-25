Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3734606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 02:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jNQy5ftd;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=JrZZGSk7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8038C80E5F;
	Fri, 25 Dec 2026 02:29:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AR7szSDygB3l; Fri, 25 Dec 2026 02:29:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A6CA880E95
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798165789;
	b=Y2gL7cGmRhgpkbuxlFsFErfh2NakLCs6FLKanGvnm4m9orE3JgiSmbmipAtUkS63mSng
	 SOYv4mkaE0+N/OIZTxmCHe3hrGOgGTi6rnM11NUNmkWFhtCoyqHzSF1/WC+QgOzcUxlcx
	 UFhmzgZnOYUj2DMIICmHCbpFpBsZuJ/mTJyeuMKto0L+oxHj+Ab9oCebK8kl2g4BQ4p41
	 NdCPKo3PSuw7ykimHj9X/olAkermn1srJ+Bgw647JOF2hvx0HzjVQOFh6rZE5EaL2aT80
	 8AcMke8QBtAyquJMMFExiouMN3zfIEL+Rt2a9NjBVnkCcjHzOB966j0K6eurCKDylbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798165789;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5BPRrP/rcIpSWDGH6+R9JK6+St9/NRKKVdZn23FY9uM=;
	b=FfkXPvwfKT8O4ksPlk+uJzrT4Zxos9Kii8MALMFbN5A3R7G2zJVbrZJ3hU8r0RcVK4y/
	 z5SJS93EaGh9OL4e18KoqQp3WCM5fVJBFU7ty0EsIzffrFSQt6THQDk4q5LnLMsVrQm+4
	 QcoSI5xW5yq6j41qLbGWmef4FKeUBU9lMqP6nyoK7mTdOHfnhSHpD7xPy/mtHL0mDGIEf
	 oA2KhPFRXCKY0udjQhY6g8LZ8X6ajDTAVCxzC1ON2SMr8Y4Y/0RB/RWIDIFEUPVg2V2gG
	 2JUTp/Zrs60B+6iiwOVesV6cJtSHcmf6w7R2MooV2hz4IDwgVkdgu8ejxWVb57TIxpQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798165788;
	bh=5BPRrP/rcIpSWDGH6+R9JK6+St9/NRKKVdZn23FY9uM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jNQy5ftd6IR4hE3YyiM16asuu+WYW8Ku8jYcuWJQe1K+DXDRI1EN5HyJK3Qx6YEqs
	 KxHHF9PtwcpWF/W+q/00gxDGyRijwqTtn8NEWSte2AxXkoLxNfFj9iWxMNeN4RMlUs
	 Pg0INOeYbLd3XeAAIsiew74pWWNX+WmW0cd11TFl9/WUaG+aSL6zlM0Rmdgs8yxRLs
	 2E3i/GXVWf8X95idsqNuWDh6TNs3DtCp+qOYKYhaiianv5hqAyUangL40szFFm4gMk
	 QvGOgZUqzizYpESthQ6PKbiqCqS82mg3jCnH0yNfUglw2sdXbayDSgRmXygIehpbaK
	 MUFYvWS0sV4CQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A6CA880E95;
	Fri, 25 Dec 2026 02:29:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D3CFE3A4
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:41:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BA83260726
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:41:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kwTfxcQplfnY for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 01:41:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C082E605D6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=35.74.137.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.74.137.57;
 helo=gw2.atmark-techno.com; envelope-from=mizo@atmark-techno.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=atmark-techno.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=atmark-techno.com
 header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm
 header.b=JrZZGSk7
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C082E605D6
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
 s=gw2_bookworm; t=1798162898;
 bh=CjXZAi8RN1KzjhKRFznhkAzZZZfJ1o9ZqFmgfU3lcXk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=JrZZGSk7ACqaqX7EmiVAGRDurd58OfxcUzgWZKVqTPS5k8FCMpVtHMsc971eh+lYZ
 Pvz6pjiFufJM6ZfPSRk0uROhEJAHloq9akJmFdzI4vVUlD0jVdnTdeS5f1ZU0xr+J2
 v7hrruSpDKevfQ1w03+2Xf9RbBabx2iLUNKWs7yEyWmeQ2I3IWH92o5p8JPMjjp63m
 +elrmA/VsqySitvpiBajsLJuVZeJPtebEWhf8gSNK33SezbhWDVJL/e6btH9aFuxYw
 7a6vibLfii1MizMrqvBTXsKz5VFnvdfZw+YWeDtp4BJb4WVktWwJtz6IXBLr7hzt0s
 X+0Asn6KQvDdg==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp
 [203.139.65.40])
 by gw2.atmark-techno.com (Postfix) with ESMTPS id 958AB2AB;
 Fri, 25 Dec 2026 10:41:38 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
 by sv-prius.atmark-techno.com (Postfix) with ESMTP id 5AA10C02330;
 Fri, 25 Dec 2026 10:41:38 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, wqu@suse.com, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
Subject: [PATCH v3 2/3] fs: btrfs: enforce the symlink recursion limit in
 btrfs_lookup_path()
Date: Fri, 25 Dec 2026 10:41:36 +0900
Message-ID: <20261225014137.437401-3-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225014137.437401-1-mizo@atmark-techno.com>
References: <20261225010157.404767-1-mizo@atmark-techno.com>
 <20261225014137.437401-1-mizo@atmark-techno.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 02:29:34 +0000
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A symlink loop can exhaust the stack because btrfs_lookup_path() passes
the same symlink limit to each recursive call. The limit therefore never
reaches zero.

Decrement the limit on each recursive call so that the existing check
prevents recursion beyond the depth specified by the caller.

Fixes: c921aa20c368 ("fs: btrfs: Implement btrfs_lookup_path()")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Daisuke Mizobuchi <mizo@atmark-techno.com>
---
Changes in v3:
- No changes.

Changes in v2:
- Add Reviewed-by from Qu Wenruo. No code changes.

 fs/btrfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index ff766e5c9a5..e08c51a534d 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -321,7 +321,7 @@ int btrfs_lookup_path(struct btrfs_root *root, u64 ino, const char *filename,
 
 			ret = btrfs_lookup_path(root, ino, target, &next_root,
 						&next_ino, &next_type,
-						symlink_limit);
+						symlink_limit - 1);
 			free(target);
 			if (ret < 0)
 				return ret;
-- 
2.47.3

