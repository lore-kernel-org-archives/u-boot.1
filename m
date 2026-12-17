Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD18606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Wv/QzpZu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FtS+pCcE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 41AE8810D7;
	Thu, 17 Dec 2026 07:06:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BlP-cqQdSrLe; Thu, 17 Dec 2026 07:06:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9ED4C810D8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797491194;
	b=jV4evQaDKtn+5cg1uYBjia6G1obTxIl0t4+Vb8XPLZmAP9zSXbP7WjxfZXwyD4eIWx7X
	 Um3tdZ4OlsDuInr2Dim1cZK+VRKsno7BFYujRjf9j+JQQaOf/Dbp4zN7li5Hhq7/LCf4j
	 yaH8TStvMv2L0P23jTcgLXpqnu0nU4B+sMCRUCfVt51l9PJHjnml8cPFQGx+H6jhyImvx
	 StmKznqh2pYSIKDgaZ8WmfJI0St29E29qFTr+VzT/L5swUfEC0momGZTm72U2WlAuZU1h
	 +SszUZXVU9IVN24D3NR4FX/+7pHnMGzHFpz70IgTjNDUY3WUtKQYp7YHaeTLi7ZvmHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797491194;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=EOnMZPfnVWQ2+1nvgI+IyOQbluhmpMgihpZw1L2o3hY=;
	b=EYhGfLSJVlASwZlzYDLMzXJ/vzUvLd6gHBDHy3ZHkiIy+xQnfT1MbargZZqy9/NNBgfq
	 6zEzNUFBj3ZdkbF0KSFM20MN/6Z+z0cJKt7TXIDlLp/DUhs7/NOiyYf/BNGNeWRjyTPj0
	 G3gBtZDajlbx/muA/HXME1gzGXLMX+LRO3SSJmtSABs9rHletAGWhKXN8ozVcDism4T3D
	 YGcxKIn5lC/ztvn0xGBpRu5CxaPsetXmd1GKrwVPybF2ywyEcESiU8Z2lm0RmKHLKYvr0
	 0C0BDIN0cBjKBlQwbs5XtUHTGjd6WqsXxO+GT2LpDPBDdD5RzQZD3LD44fnbqu/YAXg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797491194;
	bh=EOnMZPfnVWQ2+1nvgI+IyOQbluhmpMgihpZw1L2o3hY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Wv/QzpZu4SV/76r1OCRqfg+McuU4MsAyYUiCyu0ZuiONaMaRIGPLN+zpU4yCUq5xh
	 EETrU9GX1pByCDOzRd1dOoBk2LN5dhACMDhU2ttaKtIUZTX+ZPsR+w5Qz4VwKOFgWe
	 n+w1urISWmJdx20u/9HOLqEVn5oXWf2HN0F752pLZlhE8TxGf4Q1VtNkyV5gPdht/9
	 SJyTLVXHdvXXl81Ql/wxmj79pxAkb22GeWD+EOoYyt0oTETUurRcfkjm/NZ3sfq8DX
	 myYoSe+/v9mbMJPdtyOojySv1ugrGeIvcCYHB73Q6cMWnCWDkw+EP2CWXyjxtfbnSL
	 h15LwPG491trA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9ED4C810D8;
	Thu, 17 Dec 2026 07:06:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EAC88105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:06:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D69B5400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:06:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4Xp4f4UAWyYR for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:06:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 517E340201
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=FtS+pCcE
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 517E340201
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:06:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3FBEF46026;
 Thu, 17 Dec 2026 07:06:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623711F01564;
 Thu, 17 Dec 2026 07:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797491189;
 bh=EOnMZPfnVWQ2+1nvgI+IyOQbluhmpMgihpZw1L2o3hY=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=FtS+pCcEzQcaDpJhbKafXKTtg8LfSudsjd1YAEXn8IiHyzdEArfBi93TObDfWufmI
 JTtpvFSyEdqHgJAw2vAcJJwbNRIwql54qLewna0Sj8Y1Wuw/BLJ8aolI+DorXppsbG
 Crb4FHe5xzqbmXSy/+4i+iLExF/KZMco8Idl1LJ0DO4lN/7SRGXHv9MEaZQGNNoglk
 A/WD6MaQSaSJjHGlEp+WHZKoH8Xzf32D8d+//d0thE9dZv3AnKk2ch7oZljPRIPNjt
 j8g3YApkwOSJcIQKn7GrgIo3vp5LVo9/Tr43qmILeDe3fonA7/GjvyIWUap4/nyJzE
 FS//oc7HlUykg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] reboot-mode: update env from every reboot-mode device
 on boot
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Johan Jonker <jbx6244@gmail.com>
In-Reply-To: <20261020-reboot-mode-env-update-all-devices-v1-1-62f428488321@oss.qualcomm.com>
References: <20261020-reboot-mode-env-update-all-devices-v1-1-62f428488321@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:36:23 +0530
Message-Id: <179749118359.26825.2396609445717656768.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=582;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=nppC/a4XiHC2a3pq8Lx5+muYtXAe+i/Q7zF4aHbbAcQ=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVOz8Vfp4m+YEz4slil6wSn0KPSRVXnrJyv7q3XKC1n
 TPWTfFGRykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAExklTgjw1vHkFv+bJVxj5e4
 3V+Qc6X7q/TZWtlnFs88rvZk+Jfrfmb4KxX2Xdn/MYugvNjsjYvUXjseyqkU/f1nwvsrL2ctPlL
 5gwkA
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> REBOOT_MODE_ENV_UPDATE only updates the reboot-mode env variable from
> the first reboot-mode device found at last stage init. A board can
> register more than one reboot-mode device, and if the first one has no
> get() op, dm_reboot_mode_update() returns -ENOSYS and the others are
> never read.
> 
> Iterate over every UCLASS_REBOOT_MODE device instead. Devices without a
> get() op are skipped, so the result no longer depends on probe order.

Please rather squash this into the original reboot mode series.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
