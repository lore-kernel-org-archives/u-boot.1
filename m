Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A8D606A691
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 19:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kIieLLWO;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=shYoUNoa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7C287405E8;
	Sat,  2 Jan 2027 19:54:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yUfT1ze5AS2l; Sat,  2 Jan 2027 19:54:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AF21E405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798919674;
	b=LrmXCV0RBJ8k8Nz3wvVEDcfqyv2In+jB77S8GIYmhcu5pt2aEzpRGuWAKTNCg7RUwa/P
	 bn9eDhNEdAIDnO1Z3XgoJbIcJ1l7LE9S3KXybtv3zHLd0LzxKB7b9lRYbzPycGcQAKh+z
	 vfoqRrvehuhLv05Rk9SPDZVWmUu/flFUlPdjg9Lvu3Fb6bgtzBiPNM4ZBAUypBrjfQ1yt
	 nxamVOIjwuNlNwhNMl9xeatN7dQdNxfxFjTFtQdiG8ODW+QJ8l5p30GrkY+tcdUC2KEmB
	 nbhZ9EgR+kFpLLNsiXPM7Eq3zqSDge7r+yk/+Gsd5PSepN3iUL2e629RX1K56kI9G1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798919674;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=gOLzYCT90hqe6MTMFDz0yPV7R19avSyLLm6xxAbBuww=;
	b=iXzzGboeoVfmFEsEtSFwAJCJsMCNQTsFB1p+hJqSlI0ICHT+J1zSAwo4ihwgI6ofn9zI
	 F56qLHLj+253z6TUdzHGt2S1Ku0iezUESC8xGNym4qTqUScFCVVTJG0oD4wPsp3IbDklS
	 ZQvYXQHh0AFolcnEH622HwJq+yAIYo2PqG7rLbDgw1X2Ti/bXQnxfFtCx8R9t0MxJWbfG
	 N/c39cZPVqxehKZlhdIQLw822YKzS8z4L4g2AKnwx1iU4wNvKnTufm7RwgaZ/Gz0qvbRo
	 8VJUA384odnMfydK95Pk34ZRElYs0jf3G9Cc7OuDTi0Vjk/brUXHz+dd0SXKyOXDHIw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=shYoUNoa;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798919674;
	bh=gOLzYCT90hqe6MTMFDz0yPV7R19avSyLLm6xxAbBuww=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kIieLLWOJxi4aqzLrjkh+bsuP0rr4ly5hM1NFfybN4Xj0F2qWJWfwW31LXbTnoEwz
	 /pQTgBcLqJe+dpPdCVgnhl4hg7HOf9/zjlJyX6KGr2f2niDnLyMqQgIytXDV8LfpqR
	 5IYqN+QP/2YsDbmgmsddP/0h+Zsmmg3xt32PfFmzINH5Wp3qzsTzd1YyCTaFAKqRCC
	 BbPhCpM+4ITsZ1gYEyxXt3xHRitzGs3kKJVkAcS6gP4qc0lfonSPvVdhGhuUTWA6YY
	 pgbvkcfXqAB3o287r2z30fuvMG/WIkt2A2+KBvqQqGCjEb2iCbl2kEoIQOD9uzSW4e
	 y9ncMX/GDWoaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF21E405D7;
	Sat,  2 Jan 2027 19:54:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 66B2D12E6
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 19:54:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5629340572
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 19:54:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ByhXI2WJ8W5H for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 19:54:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 92123405D7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=shYoUNoa
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 92123405D7
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 19:54:31 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-76990ef1398so405465eaf.3
 for <u-boot@lists.u-boot-project.org>; Sat, 02 Jan 2027 11:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798919670; x=1799524470;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gOLzYCT90hqe6MTMFDz0yPV7R19avSyLLm6xxAbBuww=;
 b=shYoUNoa4yDr/N2Uckrmoqfvs12ZG/HlL0vMFg8tDnliD+UZjPGBReNH2+UuS+3aZj
 Kb+a/Xq1FMbNdGZ8hIiNUog6EN9qcZHOVuwfarMN+FVdGKrx2GOZyC1F1npaJprAALdU
 XxrewKRrQfiRHqkJT3cgheBZFC6n9A415MlAo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798919670; x=1799524470;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gOLzYCT90hqe6MTMFDz0yPV7R19avSyLLm6xxAbBuww=;
 b=vsENpxBk85nh0TYeMpz3LzQ02TXpZgbXiEBwdu115diVqsqMNUma9VvH3wdG1gP2BG
 WC2o3AOE9Zwd+LvXXJtckpEsylKds/yL03PAi5qp0/Bh2Ur1sGoxaGeserpHDDQLSUcL
 MCgLhKkeluBznJhQ3U1H16c1hmy5J5I2tb696A9EYn7KMFl08jbWK/wr/+sDALsIJo5m
 9xvjoQJwkD6f/k3JakmKEW4ASIguusgm88vtMTelh/pjfyciy+HWRnAmU2Pwerkvf3SV
 3M4d7o3ASQrm5aECZAJdz3YdzR/19ipR2O+LhqLhjTGAfE3VdmjMsg6pq0EchdkkDBVP
 vYXQ==
X-Gm-Message-State: AB4q+uFUjkKQ34KOMx604wmo24AIMfMgl9uloQdkHPtv8C8VdhlPxXjZ
 UiWX9eIfN1RSu7mGy1BldthDz23ER7X3rslHtnpEBOBE62MLbohAoe9mLzv29YRCtbY=
X-Gm-Gg: AZFdTZc78jhLpzaeCDg3NqrNB4aIskuF/Yn6Yl5MJsW8GMVAztJXQQLKJH0p9emdQK6
 fUE5u6gdRO4erKc7uFKzMqhIQDFst+xyhBUsP9bWPPxjkagU9c9nsMivGrpWNmo56bs0s4hLEgu
 uhEnWYQBSP6fWlXStjwVgJQ5S4vj+zNLMfZxcTqzTb6FcfdSFNLTMjaYZITFo6c8BvNolJPjO33
 SX2xDnHd7EwBdJ/BHdaQqMkjU39+2feXmU0JE7dVtT67oignhTAYEZlDR34VxIUFPv6/Q2waerF
 FbX8H+npMsXqTXM3VZh/okfGWHgxrfloN4PFeHylyOlkVmxpclefGsiuW/AEmcc0qjjvOrIBeCz
 3Y9daRil7zoIOFFeKDvFLKih1mWthPuuUgYutB3yIs0Wzsnm9EW9I1rQKHhqnbIWHStIUp2UsDZ
 RI3chWIiol+2KPcQCcH1LxmBRASlsX2LdD26rRQP4nBLXO1bwScqNTUdGIBy5vy9MOez1FPoHVj
 3Vzm5IvXsZyrmI9+k214804gNQ5cj4jDrWMkIKMHIVoIzY5N3JYYCoohoO1SkiNUZcz3bIhItrR
 x0xPTz9KPrvV0Mvb9hvap0sa/HCCdLuKilkW0XyuQKkj8eSxmz8XY6tHMHAuDLXSS+J/k1L7zJl
 6cPw1pD6yEpcTF96KQZWS/uPK/Hsi3Oa8+eOpyETWWhb1Ve85Epk+1+X5oxlFUY+vx3Nl5cTGgc
 Ab56qW+JN3CvCQmsjCvkxPam0lQw/fbtSsxSctznr+YEJwO2K+5pw=
X-Received: by 2002:a05:6820:201a:b0:71b:8238:4e19 with SMTP id
 006d021491bc7-73abcd62a09mr26194920eaf.5.1798919670349; 
 Sat, 02 Jan 2027 11:54:30 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e683e6f57sm32489504eaf.6.2027.01.02.11.54.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 11:54:29 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: u-boot@lists.u-boot-project.org, Bryan Brattlof <bb@ti.com>, 
 Vincent Jardin <vjardin@free.fr>
In-Reply-To: <azjU-O7q6YFnPHTk@nxa18884-linux-1.ap.freescale.net>
References: <azjU-O7q6YFnPHTk@nxa18884-linux-1.ap.freescale.net>
Subject: Re: [GIT PULL] Please pull fsl-qoriq-next-2026-01-02
Message-Id: <179891966935.1039177.12420007709550332462.b4-ty@konsulko.com>
Date: Sat, 02 Jan 2027 13:54:29 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 2 Jan 2027 18:44:08 +0800, Peng Fan wrote:

> Please pull fsl-qoriq-next-2026-01-02 for next.
> 
> ----------------------------------------
> guard dev_read_u32() with dev_has_ofnode
> Increase pin name buffer length
> Add Layerscape RCW pad-mux driver
> ----------------------------------------
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


