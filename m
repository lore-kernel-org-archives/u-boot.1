Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BCD606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 20:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QHQKOedE;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=SVNEqpzK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 42F8E60680;
	Wed, 30 Dec 2026 20:46:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tvTSBDD9HcHy; Wed, 30 Dec 2026 20:46:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 92259606F5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798663601;
	b=QlDBGBbkll/z7Qno02875TW9ntcqOSZ+wPM19kgliqKPKl1Waf9EXYziYkEotnTL8Rq6
	 iVr732P75mezCwRFgYmIBMgGYmpe9eNwENxBSbmo3ndfFEUtqSfgw6G6N7PMDTi67vPGN
	 O9L8kFeJEx4iz2cZ4yHfjYlGCLLxQXbXI7V6dpslP5JbkXtkyPhsfwvUIabM7sXEanJ7B
	 e4gysc5BRgnV2spHqfVFR9pnS2va2E7nsErg6ZIMWqxfVkokzH9Z2EcCJ+VcJngXUAXy8
	 31is0Sz2L86SSb+5YMbkVFxjsHuLhx68+89S7ikjtkpSsLzVA12/7cJKUbAIHBiTMcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798663601;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=O/1HTtp4zy6f1e/WMZfcyfzkIsN58Xn3GzH8ci4lork=;
	b=HHs7AmRTv5gEZCanF7MAoZA4ywDa6jnp03fesSJ55naowAKIELOIvB3ea6Yslq6DoPUZ
	 cZByOwnYl4j5XKpmvCvqQmOxr2q7PhrArxybRNnmdvvegq/P9unzKe4eVc3ee2rhFi9gN
	 NsyjUfe6gFTurdGfckdIL05H9X8jxigvLftTC+lRF8zMeWmus7b4XGzCAklFfAIvBLXu8
	 DXcPthHfBMK6r4TOpr8s3h9WgCvkUKuahJM0LDZxpqWCE0CHo97qE5ixi4MyfOoIiu7WV
	 LLqS01oAhoPcpc+OIXFe75mRSvyLorjP87/zf2IsqRmcEUdhDRwD5Pxxjh6Ecs39Q0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798663601;
	bh=O/1HTtp4zy6f1e/WMZfcyfzkIsN58Xn3GzH8ci4lork=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QHQKOedE6T/lf3/QeIVDX0TfXipGf7BFoHwnb3kZSg6AtGtyqqkmmZMKLm9k8M+Cf
	 qjlpLDbspj7s9MCfFNEHfnZcNpa6qXcwpn0qf7SQvkzV8+Ko8zCvZt/1tb6d7tVnxt
	 wjGptWnaAfOaHTNt+CJRh7jqDHlVKpZhb7nv+4pE+bw0bV4flfa3Cr+mAhbixLBdiO
	 H0xWCsNzWm47Nof9HnMUfjVYhL9Doe45qKHcNXlqtlzny1mCqJKRd/LSHQJ9YvDyL2
	 qTlV3c2f/vbNP9xPY8eZYoQYX6lo1We4bQXdYB+Yq/Hjo4T5vKFCkFmqRIDPP3BXY/
	 FNCngWJEFTsAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92259606F5;
	Wed, 30 Dec 2026 20:46:41 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E342E448
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:46:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D513B80710
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:46:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rrT9cSt9-ga4 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 20:46:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2D167806E1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=SVNEqpzK
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2D167806E1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:46:38 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-86649c37069so5173009a34.3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 12:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798663598; x=1799268398;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O/1HTtp4zy6f1e/WMZfcyfzkIsN58Xn3GzH8ci4lork=;
 b=SVNEqpzKlU1nIJb6PRLYQFhJN7ZLQORBZOixqK8D7YbAPNXZiWfvd8B83uMxu8D5cd
 FDmTOtbD0eBloiFYMJNJnLtspkHg+CtLeVb1x7fxdC0ryAQqGe12Xi0tV32wKpOBgxR3
 ZXlgqCtL5TObtMrtJdnN8ge1mylUkhBSRtRus=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798663598; x=1799268398;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=O/1HTtp4zy6f1e/WMZfcyfzkIsN58Xn3GzH8ci4lork=;
 b=w52LZK1/pUGe9lffYuGhjvZNOip72TiMyqhbdOi1EmY9m+j0G5tZ2YUv+8utJ8dnEt
 ESpvweI6Ldn9DpeJr8c7UF7ulEa+B6suY9h+9GiapNhVIv7Q5Fp4q5I33hpDFXfl73/q
 OaH+Mss2eycr5DwptiqdKAJsC4oj3bIJA1KC6X5eQdDLfQA/bpXFjHspFpT5SjZyaKiq
 CsVm6tQy0w+aqraaaPrvK4cMhkDBVmGC0okVLfwCJWaitVLJN2Iur0EpVNIXukuYIPjR
 OcCtLeXH+DiBR40SBmwvRR9AN2r0zf8H9Bwr6/5ubp7FrNR10VeWl+PFf2HhFajg6Sxu
 FBAg==
X-Gm-Message-State: AB4q+uHbPmNGJMn+dgJ2wG1WS0fPJGT4rt7sb428qfmRVTCeGjANPcOa
 96RSLwM3kinjTHtQWen0uHekYrAONCYnoAZwBw4S3JQT/IXownsOMxSBhp1wVT78q7Vpt+bTD8c
 pHAQ3AAt2YQ==
X-Gm-Gg: AZFdTZfq+Tq9XurAtydPdr4nU3U7xfDmqTRzgBiBY0z5Q6j09nFT6sGD51LPPgsoCYG
 5A0xMHAM55wsHmreSO6G1gZz8Fi89BLzSiDW50XrXRqFYZwFCGd9PDDc5aBhIi5LoBIk8eoI3Qw
 5Pwj6Gjq5NLLJOyqjjNipywg0W8yThXxxXFAiC1ogxNbm2qjwhaKF3HDkx/IuI6B6Q8P4NHaKC0
 r9Lxlyb85UPK9dBDGaPRCgztq/6kiVEGHbVC+bWz4TBuyDv9iRLoe87R4/DYWoGBjarhXqcZqSK
 5O7zMd0MAQgE6PgF989XXp4iBS12STT0klOAGFIOjvL1gphVcbwciuYiemxUR5zyvApxc2K1kAm
 wzTRYfryS6TdULNlJyv27s0991KpcD1nAD7FUfWM3Euhd9mu//oDR4Na7jEiVdrNs/DZ6K/95Zy
 GIsS2YF9ieWLm8eSv4FMbf5tqnYVNLLSULy3gcyOEsNWObHpq5GIIhRYV3NRShpVBbf+T+m3deC
 bD45M94g/IpgfzhXnhKyipMXwXP+d9y50y17TpzrFod2qHAqf4i2E8VKQG8sbsJcVBRW2aDsvth
 3K5Rm2udkLInauaQF2/Ot95F+3lTcJBDVFrSRYoBOYj9grjM2KNNChVI74k/1ej19bw2Csh3IaW
 lWZORz/SIXIKuJf4TPFqRBpSnmvEKAS71QMkbYkkwRUlvS2ApA22ibJn1oSKkYI+W09/53fwRpW
 +ctz0I5DZ0W/Xy/Y0BCbxqea5F6UVfpA9K7C6oht42nAWsFFLbjlA=
X-Received: by 2002:a05:6830:254c:b0:868:7443:f837 with SMTP id
 46e09a7af769-8687443fcf3mr6348008a34.6.1798663597736; 
 Wed, 30 Dec 2026 12:46:37 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86853f0e304sm10034983a34.13.2026.12.30.12.46.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 12:46:37 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Shiji Yang <yangshiji66@outlook.com>
In-Reply-To: <OSCPR01MB15019E826CE13922782DB6C78BC5C2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
References: <OSCPR01MB15019E826CE13922782DB6C78BC5C2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
Subject: Re: [PATCH v2] cmd/meminfo: fix top lmb information
Message-Id: <179866359722.141134.988829947014473205.b4-ty@konsulko.com>
Date: Wed, 30 Dec 2026 14:46:37 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 00:39:49 +0800, Shiji Yang wrote:

> Current show_lmb() uses "if (lmb->used_mem.count - 1)" to decide
> whether this is the top lmb region. This condition is incorrect:
> it is non-zero as long as there is more than one used region, not
> whether we are iterating the last entry. Rework the logic to check
> index i against lmb->used_mem.count - 1 to detect the last used
> region. Compute size accordingly and skip print_region() when size
> is zero. We also removed duplicated "*uptop = rgn->base" as this
> was already done by the print_region().
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] cmd/meminfo: fix top lmb information
      commit: 0ab724cdc380fd26cb7e8cf87315947be602d1ca
-- 
Tom


