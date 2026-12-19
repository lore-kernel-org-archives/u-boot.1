Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7C6606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hNQ0IdS+;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=oFBXCHQI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A962C60673;
	Sat, 19 Dec 2026 14:50:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dF7bhta7Yuru; Sat, 19 Dec 2026 14:50:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EDCEB60667
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691841;
	b=Lpxfv0m7TvbNaxsuZWTkmvingDQYv3KUckUMMQ68oWj+xN1CwEbVOe2hba8Abp6MclQp
	 LLQ1W2GHVg9gx7BiRSBuXQ1I2ziJhEJuaDeTXLcwWlSStdF0n0YfhkiRK50YizOdaUPEn
	 d3eJZVpmHi11XfAIiuivXF6fhsdORdQoWnXDCq5SRaK7zbzv+zWweH2WSyqTMSVIKq86v
	 cAWizCqWpinpvkptG0dREadl5mZu0mJ2NV2rfRJBr6qp+YG21EJFPVcGDKkbPaedSc6Af
	 Y6qVDTACusG7WIKNY2IW+sD7hWny01keokYel3YvkmPajA8TxBDmDUtTq3FQ4IRh7PQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691841;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=IkZubxKbTEpQQOdJl/xHM4dVMEgUMDgrySFJfuM6GDU=;
	b=nczMJov8qE+xcqdPiePN7eLIwfaN+wVgALeT2RzV/vrHON79ZgaJgiNn4CoYxdVjnFZz
	 e66t9IQiIXIBn1P20pa3bn6W0+VzJz5HCLx71OcMgdijj4yHZ3xmiPzWEztTKwkzGUSPm
	 8OX5gMPhs3UqvfKL3mn9CB2CK0TJIwk2BdbNgSUU5g07ezmfoa0EZvKn83H31APQ9Qup8
	 j0XjaPMkn5VcUIUywJJEeSIblVwPez82qxfDJvL7rqm68I/pFDWvQedoxm3WOwfDYaG1J
	 mxTLSe3IL6xHDH1N7743aL7p+pA+BStCdGvS7ZwKiBSIeF2MOs/pwcfiO2Qbw+yWC7Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797691841;
	bh=IkZubxKbTEpQQOdJl/xHM4dVMEgUMDgrySFJfuM6GDU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hNQ0IdS+onz6fxdh6hcRvIzxXFoc7KzCQdsU/pN+33EIks1KQOT4PLXZxdU1Thpg+
	 V/9OaFwLAUuiY9h2FVt2KLYpIE6LoCb2HDYIabgiXYg0vzT3C31t5hwFbNGSjyHPsj
	 6vp/OlIUeNJkIocRUpjgWGlDdkho3l1lPOTqNGp6V9b2DXI62waUscxi6TJVbMufVH
	 U/4VUeJ4zaOzR+IrFuPg8tQKpYuzk8neEC0rBoEMeRsGD2bFgI4P+4Nc0aft9H4qD6
	 gC5Y/kkn6Dl3IzP034xrzhSEQemdXJGMQnR2ZTFLGu/k+miUabGSa76Vy2HOozRXw3
	 7hMYXImJNQYzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EDCEB60667;
	Sat, 19 Dec 2026 14:50:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5643F6C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3B89E8222E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ThQT7xh821zg for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 14:50:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8E6E08222D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=oFBXCHQI
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8E6E08222D
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:34 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-8654b652497so1825006a34.0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 06:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797691833; x=1798296633;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IkZubxKbTEpQQOdJl/xHM4dVMEgUMDgrySFJfuM6GDU=;
 b=oFBXCHQIU8mdAs20I47MeCIO19BUjGz2Pr0J7c3jQcG0+SUY8a096ue2jvZh4NWwsI
 1eoIaXkQ1TKCjgWKJJn9TE+6AFbKtXDUyQqjNSna9uowXcCUKrIEgVyMYQ8i4PsUi1N5
 yVtiYckqhjsTYVauwjFvUpLhLZKS488hTW5K0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797691833; x=1798296633;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IkZubxKbTEpQQOdJl/xHM4dVMEgUMDgrySFJfuM6GDU=;
 b=ZKnkjgsSFT7mUyOD6chWlW4Ziu5h2pVXLF0TM6OxG+PzQJBEgEZ7wSBvekCOpuyMCi
 YqlPZym6YPOv+on3GVvIyRhOMnUstARityNhsiGoXj1id9B3Jz3wOd6mygZyWtB0oAUh
 9fKGjQcYskOQ5iNb0mOGUeaG4h/y23TRSHZoqunIOUVU11GmBledkXfdCqt0rF/3/2R/
 sViQagHxzokmFNKF18YwHk6fQuTFvCAIZcYk8TNaMnDArL4iMzWDQPM8xM9048xlmIqt
 jcDa15btGo+EDR/7qWG2fm2Lj1inaOYUGwf5oQY0aqVqa9IdoXzYr54GXUY5qTQT5Gia
 30nA==
X-Gm-Message-State: AB4q+uGQMA9ajiREfANabSoU83aRUOfEC4NCE3M0wPvseAKjKO34L4nH
 gZ6wpvTzOBv60ArgBTnSYfwLXV8kICsj97tp3BAiawQPhD6Ak1ltG6N2tgV4sZ6YBjf9rI5DsW9
 3WmFslDfYCiTX
X-Gm-Gg: AZFdTZe7p1r5qtnNRpBfnOuqaLtstLxhpme95E+LCcv3RvhiYf7KYq2BYtH2/o1rpl9
 buM1nS0m3B0JxmkqPYWGjtJL0a+9G2t4UK6WtKNg1vDmcEuVcLRRm/mGJlxqHGm1kbucdQb3Cbu
 DDg6I6O8DksZDre91wGMMIFCF5fufTspbCQHh1CFzutvKK3QhU7BV0xeUAHDBJm4012Hxt8O3iz
 MwoNJvBtnAY1r4pxFQbH/D0Yrg2dVU4DYj8ZFHmxRzFrmEXejmg6AxScq/S10kCmj21EpiT8kyx
 GjWb8zjB5TOSBx4SFVDSwK03s/E4RCO+DJU5Tn2/1g/yZW/g37LHz3W9xQnXbITnwRxTjrGTbdp
 LJL0nhbOZLv+q26zzdBdpr8YBFT/hA+GK/PlduR2C0aSuQaMiG7xtWN9Pukc5qiADOzkiVyfQ2w
 TkX576M/mgQPSU//CI+0FUlnis15OEoJClrOcn7+2fzpCmd1S/BuU54pg7TaxWy6+ZgckaHsR8U
 ni7nicqrdPsD3Q461T0cJIeY6u/C3t5vjHCFjkxHZOYw5n1BRPXOlxI/gGlt2DT7rt/a+Bq/9w7
 KlSSVL7zZhLpXTM1Tl9KbGMkWOtrU0QzS7NCe9Yg7Z9jF4Rswr3F+pDiHNxKQEvR7swDLiBAalk
 WRSFEPghmEk53Li4B6Z4Gsvm7ITVACoVoMJfhEtEn3HoidnZ9t66rjr8VJnIJS8HdNTTjzyMFHo
 U0Q4vdL5hlY9Bk0cG7WKqWTfdg/URpquFXYF69bi/RuxisMJjPVUU=
X-Received: by 2002:a05:6808:3c48:b0:580:3b87:91ad with SMTP id
 5614622812f47-58543552683mr1528902b6e.61.1797691833247; 
 Sat, 19 Dec 2026 06:50:33 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-585664aad72sm1323205b6e.8.2026.12.19.06.50.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:50:32 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Alexander Stein <alexander.stein@ew.tq-group.com>
Cc: u-boot@lists.u-boot-project.org
In-Reply-To: <20261127153515.2355053-1-alexander.stein@ew.tq-group.com>
References: <20261127153515.2355053-1-alexander.stein@ew.tq-group.com>
Subject: Re: [PATCH 1/1] bootflow: Fix error message when flags are not
 supported
Message-Id: <179769183226.2134190.9505185452469471162.b4-ty@konsulko.com>
Date: Sat, 19 Dec 2026 08:50:32 -0600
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 16:35:14 +0100, Alexander Stein wrote:

> The compile condition is CONFIG_CMD_BOOTFLOW_FULL, not CONFIG_BOOTSTD_FULL.
> 
> 

Applied to u-boot/next, thanks!

[1/1] bootflow: Fix error message when flags are not supported
      commit: 4f8aa7db7246feaf2b05c0bd02b4d19b26de297a
-- 
Tom


