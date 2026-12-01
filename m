Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E176606A327
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 04:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ChmfgX/C;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=Ha/3YdL/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 34C2F4077D;
	Tue,  1 Dec 2026 04:27:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pEscKNwVEz0j; Tue,  1 Dec 2026 04:27:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 477B940774
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796099234;
	b=ABFReSZ4rveoD/Dey/JVzVVgsvEpobsZL3+VCtIiTJuybBhyx7KPJhkX7M/3c1nXyYTr
	 3/v5STfpPRa+x0oqrZ03O9P2qTUL/4Mr/rJudvSv9GJ14XPwthBYAgY3Y7nhsG0FqIrUS
	 Six0utLyiYzBKmTm44LSM5DRjD7/a9ToKR5MJSEVd0F3rAZGbrRhSLaeS/I1rFMFDhhHZ
	 pzg/Y6wLWw9kI3SQyUsCvD3ZI7jH2axoSjWLskksJ+ifPv0up0xPd6++Ageow7zfITIpF
	 wK0mWrrOelTgvqAJFN89Nt0K8uMM9bVKTKCt6HRHS+A8ks35kogorZBJ/pkyHI+yBoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796099234;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FLLcLEU+2TN1wt1Om44f4skUkoZHYMWGYro1dVmGLCU=;
	b=Q9SGMnfqcqHJadlbRbCZ3zcwC0A+2GCdSVFhlNbMK2w9gWG9bp46s9rswL7FQbcakSeR
	 z9sbWuXxvqUTkIf8kOl/WE9sEQFPUjACwZ2rKnIubF/VE9jzFyn5GNmSo0WDhAqe9SrQP
	 ATLBmlX7MfPU+RxGRbNl+lPrAl03mTjFbMwZ8c/Gf04yCRiGYvibKxnKgSqhIdCE5CIzj
	 T5kpEc23jWWkNK3DguK12Hs6MmpZB17GDpSo8Hj4F12bmIPK76miUL8Vy31qsjtzJA3FE
	 xEzMuBJFizjMywv5Z9EGMCf9e6fqkVAJ/P5tgrqVidnCArHsELIeRB4E0LVNRrcKwqw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796099234;
	bh=FLLcLEU+2TN1wt1Om44f4skUkoZHYMWGYro1dVmGLCU=;
	h=Date:To:Cc:From:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ChmfgX/CAvWO/g7C4vs4T1mQ3P3wxET1QpgZ/nqXLdZjroBatopExhyfOVHozqTG7
	 a+ch9CkXh4DHnmuWbT49rFdzDCb61cfR+ePD+A081XmyfbzzbreiI9o3m63q/dYfmK
	 kSHpz+sYnULbXgCSFFCF03HUASsk0iqe69HyKueP8CP4JhTcrdnPWIo+T4Xkimre9U
	 bBrPUUQRT/ISPwJCNQw+WjKvVWTSLR97y6UDIyXhISIFgbyLDqXj33PVI5YYxMDpKO
	 4GFabnd5ezMGLusMoCpwoSCm2hM3ZsK7cxaG6YC4S6bwkYvX2Rylv6KuB+h2upi/Rc
	 +3Lj6oGwqhhKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 477B940774;
	Tue,  1 Dec 2026 04:27:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E99B6325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 04:27:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DB1AA6077B
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 04:27:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6UQ-DAuT74L0 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 04:27:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C565B60768
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com
 header.a=rsa-sha256 header.s=dkim header.b=Ha/3YdL/
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C565B60768
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 04:27:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D3E3910D341; Tue, 01 Dec 2026 05:27:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1796099224;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language;
 bh=FLLcLEU+2TN1wt1Om44f4skUkoZHYMWGYro1dVmGLCU=;
 b=Ha/3YdL/0eOVeaF0SS9y2q0EIN075DAIyOPczzq+hRbT7t4/JmdjvnnOhNIH3valoCuemU
 SCLod2bkgpTYFYKCy3AlibyuqoeR4mret5DWseFgcHLtp6ZDIPTte1h4J+NksQ5d/wpjCs
 J+7Wn4QGqXHPwAmmB9qZ54TbTpVRN4KWP4NHPVgBi/1AFsCGDw4vUdt4z+xK8jmL+SpfMH
 kZAsSSs36v/gRrl6zn+EolSTwjyYN/gzCtX+zi1mk8ed4RXz1SfM9R7XDWVDhrGfg1/F3p
 6DH11y79lqGH8RTrixHE1pGFcKAI/VWgHb2i6CtWMtdF8KZQGP6qwKLQ6LZN3A==
Message-ID: <2eaf99c4-2a71-ad07-7845-e1c223b7ac9e@nabladev.com>
Date: Tue, 1 Dec 2026 05:27:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Content-Language: en-US
To: Tom Rini <trini@konsulko.com>
Cc: U-Boot Mailing List <u-boot@lists.u-boot-project.org>,
 "Terry Zhou (Synaptics)" <terryzhou05@gmail.com>,
 Michal Simek <michal.simek@amd.com>
From: Heiko Schocher <hs@nabladev.com>
Subject: Please pull u-boot-i2c
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Tom,

please pull from:

The following changes since commit 40bafcab3bea0511eb3925da2f0fdc1df9758e3d:

   Azure: Move Qualcomm boards out of aarch64 catch all builds (2026-11-27 10:52:43 -0600)

are available in the Git repository at:

   https://git.u-boot-project.org/u-boot/custodians/hs/u-boot-i2c.git tags/i2c-updates-for-2027.01-rc4

for you to fetch changes up to 999866bfa3868925334e97f1f811a5274bf17115:

   i2c: designware: report aborted reads and writes (2026-12-01 05:20:53 +0100)

----------------------------------------------------------------
i2c updates for 2027.01-rc4

- i2c: mux: Inherit bus speed from parent when clock-frequency is missing
   from Michal
   fixes a mux channel probe silently lowering the upstream bus
   speed to the default rate

- i2c: designware: report aborted reads and writes from Terry
   fixes an aborted write incorrectly returning success

----------------------------------------------------------------
Michal Simek (1):
       i2c: mux: Inherit bus speed from parent when clock-frequency is missing

Terry Zhou (Synaptics) (1):
       i2c: designware: report aborted reads and writes

  drivers/i2c/designware_i2c.c       | 15 ++++++++++++++-
  drivers/i2c/i2c-uclass.c           | 28 +++++++++++++++++++++++-----
  drivers/i2c/muxes/i2c-mux-uclass.c |  9 +++++++++
  3 files changed, 46 insertions(+), 6 deletions(-)

To merge into your 'master' branch.

Azure build is fine:

https://dev.azure.com/hs0298/hs/_build/results?buildId=229&view=results

Thanks!

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
