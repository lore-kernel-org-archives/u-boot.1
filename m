Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93052606A339
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 14:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xK9pULRh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCX69zsH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F1AA81F21;
	Fri, 18 Dec 2026 14:42:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X1qx72tu1ghS; Fri, 18 Dec 2026 14:41:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7343781E57
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797604919;
	b=sd2iZPt+nj58nT7ulhlJikRAapHzKz025SYfRm4ZE3ETYJcaQZ1EEnnt83V5qX3/yGHN
	 qbXZpCXt2mRsHoCz8G+nDrjw1cKQ7tWRXrhYGdHKpcLPR8ZAx6gPwm1AIUFPzY80v8w7a
	 bsok9nMxXagcbF3b0VVtcUETQlt0jVb6zHNm/yBC+G8zSZ/Mfd7TQIoqNu6XhjwOpbWGV
	 HsPLw1L2zRxF2HkL9ZmL9sAkMAOF/Ir9AZb14mYkSK3UoPyd8lsHmSaDMT1aTmMfd+kUo
	 xRmvjxpOTXf1XfHH3sTYS9Vv47kNqhL2wHHK6eQCfSV15SHEUA9//UQi95kLUgqjuFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797604919;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GM9N1iFtZpp5pFqBpV/gFCsM1754m88EK7U7qhXEGtg=;
	b=QkxI8HYPQvsHVwHDMcYUiu7InxCg+NXQaCpaA4QvM6mvH4ZcGNirtUcgjZFBhBDhk4TW
	 I4lfpbdvegFLZSkOl2FBWXvdOslULUE462EDsUkh7DmrEvtWkmyJpAD2SrPcTY1q6XLEn
	 33ToOB0uKvFaRRYXy9Mp2FE4KD+AU2Z4TYqHMduxP162VhuZ7fcvh8rpVEw/XHACXfs/l
	 feIUIw3/P3RFRnKpZzCdx0jqnGVnXujX1ZyRxWHxPVLqODf3dwPP9FVm67Ge8jKvHOeyN
	 EXfqvgSofUm+bjDT08UwMq21o2XIYgMKCJh/tt3iA2QGkt/4lwjtS3ff++wepJYymWA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797604919;
	bh=GM9N1iFtZpp5pFqBpV/gFCsM1754m88EK7U7qhXEGtg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xK9pULRhDQAbkY4/Zi2qr+/YcVhA9Lk0o1j/XVFUljmn7qhoNlCjBDaIhIgJHh69Y
	 iOGHiA7wWhyXgDERNxyDDTJE1FJ0ybZ/LS1NmkzSI6fCcj2G09y9BfZCKZQyOE91OK
	 NePX7W6RwZUyVAFT2CJgp68drSqFMYiqMbSt4vvsd29Cx+eGcC3wfgNrzcB4nQXMsm
	 38wMZIV8zC0iv/IWnlj44uJATJ8HpZXaeNpAM+Kzs3ajFMvtiInNhQeyaxbQrSUA1N
	 f2cRrN96CDmfqJjDsY/y0byEVrSsgDlHEfSumJ/roc3MBElshWpN1De/dL51L8hkKr
	 2Rwl85YrFVSUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7343781E57;
	Fri, 18 Dec 2026 14:41:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5ED2A169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:41:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 452A460884
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:41:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nJR6suT7CoWn for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 14:41:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C448B606FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=gCX69zsH
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C448B606FF
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 14:41:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 10E9860600;
 Fri, 18 Dec 2026 14:41:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 219541F000DB;
 Fri, 18 Dec 2026 14:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797604914;
 bh=GM9N1iFtZpp5pFqBpV/gFCsM1754m88EK7U7qhXEGtg=;
 h=From:To:Cc:Subject:Date;
 b=gCX69zsHYHTjMJ4Gh/vWBerNWNYS2UlYWTIMygtKsVVCV/rr2703voBS8Z4Sg9noO
 u7LXQ+j06gfkjqAWRa6BZzGt3SLJ6971AkhGOxPkKF6VfhRdtupCwMBH+uTKvMMQGk
 YLw8Y+UJVWYgwpFS3R1nX6RrTn/jZI3458p7u5uTvdD08gKSeuEwtMCJmwatawTMmq
 Uj5oBhXDh+bn3Q06mfd5cdcWwBURGMUzl6R8nEc66qpjRlN9ZhfSGpxsFvmMZxN7ef
 okuEP+wnMrHiMkE8+fAwT57LBI4l9pUgsIwf3Mzszal/Zhups26sVVodyAUVd5U+BO
 8IYyUklrVFePw==
From: Yixun Lan <dlan@kernel.org>
To: Tom Rini <trini@konsulko.com>
Cc: Yixun Lan <dlan@kernel.org>, u-boot@lists.u-boot-project.org,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>,
 Guodong Xu <guodong.xu@linux.dev>
Subject: [GIT PULL] Please pull spacemit-main-20261218
Date: Fri, 18 Dec 2026 22:41:33 +0800
Message-ID: <20261218212810-spacemit-uboot-7894120@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-25.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

  Please pull from u-boot-spacemit into 'main', thanks.

  CI for this pull request is available here:
    https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit/-/pipelines/2532

Yixun Lan

The following changes since commit 2b2a68fd2c84d9a75fa39025cb9168cf7f3def86:

  Merge patch series "fix build on engine-less OpenSSL versions/configurations" (2026-12-17 09:27:42 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-spacemit.git/ tags/spacemit-main-20261218

for you to fetch changes up to 7633fcc17c95ff72c5d67ef851b73549480594da:

  clk: spacemit: k1: Add QSPI clock in SPL phase (2026-12-18 20:58:13 +0800)

----------------------------------------------------------------
Pull request spacemit-main-20261218.

K1 SoC:
- Add SPL clock support for QSPI

misc:
- Add mailmap for Guodong Xu

----------------------------------------------------------------
Guodong Xu (1):
      MAINTAINERS: .mailmap: Add entry for Guodong Xu

Yixun Lan (1):
      clk: spacemit: k1: Add QSPI clock in SPL phase

 .mailmap                      |  1 +
 drivers/clk/spacemit/clk-k1.c | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)
