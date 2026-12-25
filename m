Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1236606A31A
	for <u-boot@archiver.kernel.org>; Fri, 25 Dec 2026 02:29:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Il+FAECk;
	dkim=pass (2048-bit key) header.d=atmark-techno.com header.i=@atmark-techno.com header.a=rsa-sha256 header.s=gw2_bookworm header.b=CfncTOKK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 68CAD80E1C;
	Fri, 25 Dec 2026 02:29:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p_ynzJCmjGIW; Fri, 25 Dec 2026 02:29:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B8E9780DE1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798165779;
	b=YhRKkrijBVvaGejVRpQN1Wz3ljpOZB2/vGZiBPDJR0dNB9l6UA4vjGDYM7F4wf4mUz2/
	 544SvWsRCVWTcBDMrYia3FEffSadKDSrr6Qi5GcYSBWuHBaw6MuJiFbCeeFU02QQoA745
	 m5q1AHUrvy24v6+QZXUXdhxmqs/kLVPET9MiNOwQUPgJZf3duBJ4idkEnv8PcPJifQVXv
	 y5c4NaJrho1zcMFLLiVOM5uKnz0nB1yPNiRPl08n8ljDT083yrbeF/bMlNXfYGvJ0fy8P
	 mpHcwgcsS5KoX4fXmtPZgabbUTrxPoqsakiVUGzV3iFZOFqMl2Rd+skvCe2RrnwP8cQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798165779;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=yD5+zMlS9c4d7u2oxY5t0Wc8Yv9qsWQ6hLTPNEcgHmQ=;
	b=Yd/E+DKra1D2sYsW8lSZ1I/2L7ITR3yJUXCJB05a0W0/yvx8lz2S/GmgBPOw++gVY5Mi
	 6rHXCy1L9vq3Q+qDqxLXo4q68f7cDNXi+YPfdsR9MtMokl6xCnN1KQNmxge1bg/veSAEM
	 EkDJGd973FbRnKbDli8CwitNMGaqIF36dlxSnJjGpNLajjgrJwXnYX9nRSgsQYu4TssNx
	 uHXcWfmYw8LD1OklAJqlyOrMRmfPCdhNJEc1GxeRY9rINPcqofZ/QsNxfssio8RcRHPW/
	 4MQefVXti6UiTFaYrwMBGL/Z8yqj12PRN0jS4QBSAmP+G6DLINWyUFQtQ02fWuw36lQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798165779;
	bh=yD5+zMlS9c4d7u2oxY5t0Wc8Yv9qsWQ6hLTPNEcgHmQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Il+FAECkLUHrTXkHeDPVAV3Gy1+b2IltUJh7tj4K4r01Dyeqvsw9pj7FLW2N99UzX
	 nlhNYTBM3/0aikivQipkq0EWnXieqdYzhqZFzWoDgVG50RFG36ghXCexySJkiUv42P
	 7zZKMJVXWJV57WF97RPPyedp4r1+u/HV4hXHqpiCm7bbHUMCvsPUU3nJPWkpxXqlai
	 2RWxIvIY0rWXcSwdgmRFCvXLRtLntNU7LNjNE8QUGygJ1XRo3wMJlDQHjZSatEkMMI
	 d1czaGV3gXif6nu9DiIS1Vle0Vz942epDwn0yGj0mIhKeZQWMcTSukvubErHEICGAT
	 E4ZU58QJfV1/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B8E9780DE1;
	Fri, 25 Dec 2026 02:29:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0965F330
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:02:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EFAC960678
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:02:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WfYVbWeimDl4 for <u-boot@lists.u-boot-project.org>;
 Fri, 25 Dec 2026 01:02:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D2D9C6065C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=35.74.137.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=35.74.137.57;
 helo=gw2.atmark-techno.com; envelope-from=mizo@atmark-techno.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=atmark-techno.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=atmark-techno.com header.i=@atmark-techno.com
 header.a=rsa-sha256 header.s=gw2_bookworm header.b=CfncTOKK
Received: from gw2.atmark-techno.com (gw2.atmark-techno.com [35.74.137.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D2D9C6065C
 for <u-boot@lists.u-boot-project.org>; Fri, 25 Dec 2026 01:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=atmark-techno.com;
 s=gw2_bookworm; t=1798160517;
 bh=mrQCuXpsp7aQgNEZt104IZmQG9Tn8JdXv0Y9J2M6CBk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=CfncTOKK+NBOM86iw/ARkLveaKrvMyUtSJhJY2G8IBB9VhqjLtUzfdt53+UFwFpmR
 vLQbh4sn5XZNMFNnRqvFFdfagPzRSse3478Ux533CSU//e20HiNtY8VZdRnk/B02oc
 rHnUurG6Xo/c7pATrtvkaTgVnK+4I5+nS2IuqbIYvtwTQXd7ccu1ScsMtiZMaQcoMo
 bqFMHxDO+gWkGQHdVGSaMy5kQsMEMmAyW1NiJbuRz+Wq+YSuBY3UdYLsP45bIST1/L
 vYEkcy/yrj7xUP8SEofWvZfYLVDAft/+vtu2HQf20lY5jf0jj/H4TmRvq0653iTen9
 6ch2hScaynJYQ==
Received: from sv-prius.atmark-techno.com (sodcd-04p2-40.ppp11.odn.ad.jp
 [203.139.65.40])
 by gw2.atmark-techno.com (Postfix) with ESMTPS id D2F8A1F1;
 Fri, 25 Dec 2026 10:01:57 +0900 (JST)
Received: from PC-0139.atmark.tech (unknown [172.16.20.15])
 by sv-prius.atmark-techno.com (Postfix) with ESMTP id 6823CC0232E;
 Fri, 25 Dec 2026 10:01:57 +0900 (JST)
From: Daisuke Mizobuchi <mizo@atmark-techno.com>
To: u-boot@lists.u-boot-project.org
Cc: kabel@kernel.org, wqu@suse.com, trini@konsulko.com,
 linux-btrfs@vger.kernel.org
Subject: [PATCH v2 0/3] fs: btrfs: fix symlink target leak and limit symlink
 traversal
Date: Fri, 25 Dec 2026 10:01:54 +0900
Message-ID: <20261225010157.404767-1-mizo@atmark-techno.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224064209.321099-1-mizo@atmark-techno.com>
References: <20261224064209.321099-1-mizo@atmark-techno.com>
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes a memory leak in btrfs_lookup_path() and limits the
total number of symlinks followed during a single path lookup, matching
Linux.

Changes in v2:
- Add Reviewed-by tags from Qu Wenruo to patches 1 and 2. No code changes.
- Add patch 3 to count symlinks across all path components.

Daisuke Mizobuchi (3):
  fs: btrfs: fix memory leak in btrfs_lookup_path()
  fs: btrfs: enforce the symlink recursion limit in btrfs_lookup_path()
  fs: btrfs: limit the total number of symlinks per path lookup

 fs/btrfs/inode.c | 36 +++++++++++++++++++++++-------------
 1 file changed, 23 insertions(+), 13 deletions(-)

-- 
2.47.3

