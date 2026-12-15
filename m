Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCDF606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 15:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mK8Jd0NE;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SJcpfiRO
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 40CC740CEE;
	Tue, 15 Dec 2026 15:42:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KXMk4HKC0AZi; Tue, 15 Dec 2026 15:42:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6241440CE6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797349371;
	b=b8BYxFwQ17cFy9WopkjR+wf3qCk1uuMv3VjWnTKjw55twYnAE/OedRRT+tY0zIxgDQo9
	 ungWRupb0DP06nWZHIzDQmwzgPLXEDIzTXkluotli1+kX6ZqUvBfqCGXrEQQnAGujtSq7
	 mvxCDOypTKmhJ010YcC1CuOr9Lqyqrwab+HjoUYBjeZJ4mVyn0EmYwkrttBG5iXYobcQB
	 RAwCNUexxs9BI7n1BtjGgWfpABkvpMtAuyoJnJYEKP4LqxXNJluClg3miCoUq2H3NXpr1
	 eKOx/V6gXEZR8iI06jMJDE3oHTcj/GYj2FnR8DcwwoWnpnCGqfJAdCY43c3dkcSfz4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797349371;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=xlM8IwJkmilvVMVXpoIETiZ6KKEzQPDTd01wQ8jP3Fo=;
	b=V9xq8Q9NiCYznQjTjo+DW2UL0yOWT4OBbaPy/PUfqE1XZpNxdzUL63H5RLdKk4LymehJ
	 FyNIZVwpXqseYvPD53oioaHge2lRx8tlPegcxVOrTc54BHljX0xFGDQzvE7e+BxZsWzNw
	 tziHeILCHhRO5pj9jGd/3q1RmM5NMs077GNmPB8gXu8V5j3ZcfplzfPPGZcS3kZbD7mPj
	 EkhE/yRrb7tyDpFmqTy9+MD5osgFo0W/1FR2V5zgm5PMvnAfhlcTGLB7FbB8Yi1oUulok
	 vMI7g6S0YGCPyzM0F4GyuzrTGTvO8EpXQ4Lmre45RxeGQgbyDHUEhYFlEzPcRsE79Yg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SJcpfiRO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797349371;
	bh=xlM8IwJkmilvVMVXpoIETiZ6KKEzQPDTd01wQ8jP3Fo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=mK8Jd0NETwfYijODhmbNBfqVu6931sV+1YQn5tgn+45ykkVQOX+Y9S0PSWymFtkBL
	 UJerOd1UErFC+UahKRGiaReotIFti1xpwY/H6V789oMl2TUKwEUetKxraTHnULNDyH
	 c6mYRkRHPYp131II/dczdQW78hrJ0x4hxDvk8LZQe4qjc9BhYRW/lRGIPvEgyvU13J
	 1HYeFcu2GIhruwtki4bLJp0nPTuGundme4/IBhur/mszMDZMygEDXRIfyJQLgvE2fZ
	 Ny/Hq6sYFVXkY4Fm0yrUQ3x9Hdev9Lpe/RzMufOVveIXDZqB09B1GDScuYq4C2ioXC
	 KruF3QbSR2w3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6241440CE6;
	Tue, 15 Dec 2026 15:42:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CDD2DD7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:42:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B3C7C40CEC
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:42:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s5dS--zn4gNg for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 15:42:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CE37A40CE6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=SJcpfiRO
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CE37A40CE6
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:42:45 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-844a8bf7e25so468945a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797349365; x=1797954165;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xlM8IwJkmilvVMVXpoIETiZ6KKEzQPDTd01wQ8jP3Fo=;
 b=SJcpfiROyW3W4V6rVxwz85L1O7uCygaY+q/+vat4cUm3mzKWHpPNchoYkGvO7eIfJy
 rLwNcpDzI65G/jrEFQkpRrPQ6/kyrW4I5uWjjwqz+5x2AUwQ4d86arXaMrivP4iM4oZJ
 xcjOoqgA5XqQUwu+Nn+5JB0RafVY/fgy2c1AWnk6Ng10umq7EGfdWQIq5TFiKZ8Ql/zQ
 vQO52eqOuznRAqkk4prDbo7fGJPc3zfC8+N1n34hfPaYMlpJc8QkMyTlKx0Cyj3c8Qwd
 f2uEv/UXkRuhitNkDJ26eHWUgBeJ1EEtJogsM0VhTzoEAIQhldcWmE+VEnBkMprsaiH8
 EwSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797349365; x=1797954165;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xlM8IwJkmilvVMVXpoIETiZ6KKEzQPDTd01wQ8jP3Fo=;
 b=L3roxSAIhzJT2tEDyhkEbmRsE2/3ZSlW8wlJL/YmgXEMskq7TZq7b3RdkOCoRJRbXA
 o8cSQeoZWpiGwAJOBgdt4ps7pXb6DpMbCJRpDDBzC7zl1UnRnaBgFyvuP72XwhMI74tV
 AD5B/FN12ZDkcnKLDv7IGrm2p7kHc4SwhEOsK82v9zl4Z80Uw5HR/f8OeutpQAfpqZah
 d3t3gprkzXXj2HsC7wYc60lZaLM2ZHqrMauinKHJieIPmHDLkRYZ64Pl08iAlBfj3D1h
 ekDost5oME9XrqaJaulwIqzUwnWyd0dSyz2l6gD3zXugvsNevtoKXD0tXZqOly/moMaW
 Tysg==
X-Forwarded-Encrypted: i=1;
 AL+hErFcKwGlPtgx528WkelHFUEyOkKyf8mZSUkgj8dCLTS344diuRdMFru+yNhrAgSYq9Vr/VLwreg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGTkPIU2Z4wgelHXeB6R9z6VLu1D9MT5stNZjXbH1plNV3pm5mH
 7NJSfH47AACPJOSFLCzVGjaWWHhheqkbyXQjGHoNkDq++EKsmq4/WKIOOJTgM5+yOoYBzDMNyIe
 1JrSC
X-Gm-Gg: AZFdTZefTbuifQzpSDPuLSpMLhVaWG6iVU199ZmsDdNJo3meXqVVImG4SxnqcrizGzz
 fkyaDU88l93vsyTH2pdRlKlTXVIZrix9AM3BvWVh4P32cj3Hn+rj7pZKhVOtP0FCUdCEUSqaC0j
 ACvs4YnjElx/ZSxywa1BZJ3dzBe4A7KFhsUEKx7wCzHzvRWTfInovClSKfiIteowUnch1lS5d2R
 whX3DH86Qb1MAEpheeumQ89loVMlaM16fATt+qAZ97gxZy42Fb2lq5WcwIGKPr8h3gv3G90b2zT
 Xs6E27AxA26OFrjtteLISfe01MDA78fPd7Cm86x29sLIrMB8Rf0ST9i2Nav6Ms002URN9K7RJ4s
 +Uq8SIiBaLVeXtpHah856B7HG9EStR7Af0tvLVWcyATy0mIND0DSnaHeYkoWXncikq3W/R933/8
 2nZMS7rlU0OvWRQ5Blq6/MR9SqsyMRCxZCcumD2wU/lIcbK1PRha9A9L0KASmp8KLfUjoMsXnYt
 5+6Cvj51FcuqgX9UwoiVGqkvlAYuhqDkIdg8yt5W/n3zj8jwNCbBqyTU+fcok9+VcDW7U2qHI7B
 alqo6HtZ+Iflxri4h/9eR5pKn8Ti2P4HBlgGEmLaL9xpsDqbEtinmNVrCOpv5zJhXZayELvyGg=
 =
X-Received: by 2002:a05:6830:916:b0:862:e9e6:6297 with SMTP id
 46e09a7af769-86579923e0emr2039397a34.18.1797349364718; 
 Tue, 15 Dec 2026 07:42:44 -0800 (PST)
Received: from freyr.lan ([2600:8803:e7e4:500:aace:f8aa:bd9a:c085])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86596146f07sm2243090a34.5.2026.12.15.07.42.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:42:44 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
To: Tom Rini <trini@konsulko.com>
Cc: David Lechner <dlechner@baylibre.com>, u-boot@lists.u-boot-project.org,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>
Subject: [GIT PULL] Please pull binman-for-next-2026-12-15 into next
Date: Tue, 15 Dec 2026 09:42:32 -0600
Message-ID: <20261215154239.2505221-1-dlechner@baylibre.com>
X-Mailer: git-send-email 2.53.0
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
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 42680af8d15bb49201b298ab5f62058051c13083:

  Merge tag 'xilinx-for-v2027.04-rc1' of https://git.u-boot-project.org/u-boot/custodians/u-boot-amd into next (2026-11-27 08:41:42 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-binman.git tags/binman-for-next-2026-12-15

for you to fetch changes up to c5528dff1411d69bffab300f5e25d5f1fcb8c812:

  MAINTAINERS: Add David as a binman maintainer (2026-12-15 09:14:54 -0600)

----------------------------------------------------------------
* Support percent-encoded PKCS#11 URIs in the nxp-imx-cst etype
* Add David Lechner as a binman maintainer

----------------------------------------------------------------
David Lechner (1):
      MAINTAINERS: Add David as a binman maintainer

Sergio Prado (1):
      binman: nxp_imxcst: support PKCS#11 URIs with percent-encoding

 MAINTAINERS                      |  2 ++
 tools/binman/etype/nxp_imxcst.py |  4 +++-
 tools/binman/ftest.py            | 23 +++++++++++++++++++++++
 3 files changed, 28 insertions(+), 1 deletion(-)
