Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBE5606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 09:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MaKMKVVg;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fHWbmgOn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DCEFF40C61;
	Thu, 17 Dec 2026 09:03:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UuzX0b_EmaHX; Thu, 17 Dec 2026 09:03:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 056FF40C62
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797498192;
	b=bGdqtRdjmgdCFyQN9vJ3hlAVk0QASzYk/JVbBo7i7Wz223fWTkvrAaAB+91vcg4dPe8+
	 lGvnKfIZdO5d7CoJHbv4Xm9jUjVWBdYdAyC8HAkoy0OYkF/+xirgAfa3jA+TJBtQlOHWi
	 cRTjvg9YOcNn6mW/tojo1WVm3QBBoSxUC//WJxg1I3+Ub7G+5OYLynN/oBMwCgUgDlnWK
	 L2+i/OV15aA050eQT/I33kaMFzv5H442mxcLm0E6TJVzRYQgyBTl10rP4vKXVq59QQmfl
	 v9F/KHRIkzEZe7UP7UELZNFx25n5tZxpcelihWxhdG1RRYmOYhutLfvhUilfJP8ZZiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797498192;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8KZO/8WRMkZM2t6Ea5MpfUwzemoT1hHoQ09LJOijLFg=;
	b=Dd01QxEbEXxjE3YzC94Sjb6qJtyYaZHcrhv2gbiDmxxm9s60+Fqd3B5RJW0/ez5hhyja
	 3tgwdShCGhlfljI5CGZt5VnNy3aOsb0eB9QYqlhRFs8jVWt2LLGOnaB+f3QhU46r6Cz2C
	 7Nsh5gt93eIjhf7L3OBqTzNJzsk7qlCtyZiQdUcGI4TwkZSosvdFdVpTrdNtAuFrv9zUa
	 zpY6KFpBt2u/8icL8M1gaRPyTDIvXQYij1Z6X3y9HGLo+QdfrtzUnit6/gPZgUoHplndP
	 Znxrs/fU0VOlJHszRQB6RmSao83RTjOYDA+J5/YPu3y50L28A2g+bzTb9XcAadg3/oQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fHWbmgOn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797498192;
	bh=8KZO/8WRMkZM2t6Ea5MpfUwzemoT1hHoQ09LJOijLFg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MaKMKVVgOMAMcOMPMA3jN0MxK1V3Oa7P/7gh2qkmGXc53G5+PJvXBrh8C1gzcjXUc
	 kMwaXGWsgV5ZCTlU43QIWmsBDZUH+n8FwD9iXXvu9KChwaNIqDe/jskFtPEUIBy/9Z
	 yHXcsieQDXT2+h8WKk9Z4yhqb0MeFgv7i7AHA1iE5CxQc/IXKqnYYkHUryS9UtM0xx
	 UsfAOA+eaymFTK5Ya3yErVwwQ/RC17zEqWvoLxZLnNi7Llxn13Drjz+CXc/jbVMPpW
	 KbvJv9vgRYv0nQ8VSwAp7ZQo2xlNCIAQJEaZRtdyu2vVfcD/f9MW4HjRXvPfY3tq3P
	 ot4j+0Q2sdQlw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 056FF40C62;
	Thu, 17 Dec 2026 09:03:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 48370111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:03:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8E6FA405EE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:03:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jvOpxgiQ3jL3 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 09:03:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5159C40F55
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=fHWbmgOn
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5159C40F55
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:03:06 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so5248685e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 01:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797498184; x=1798102984;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8KZO/8WRMkZM2t6Ea5MpfUwzemoT1hHoQ09LJOijLFg=;
 b=fHWbmgOnnBM33Afo10eQ9eLWE+szlcCKrmhxGgLn2eZ0kPqx7tvuU2f/IjhHZ70hTQ
 AS+PqIBS9BwJZT8vI5u6lz7E3z0KhZTurb2GACq8SVXcEVEzsu2v2FES7ASFpucdjxFu
 mio/THaHLhlMaC6mgiQZ6hxsxXLNET1lg7yIBzBg9uBne7vugLhaDTffm2VDBpbbSFYr
 UL7Ede2c+s+69CIMEN8Kv42NRzmgVPJFT9fOXpFT2wTe18cYFbuIjN34r/Zt2vUs3Ezd
 BWZ7hm485f6FVb15q2bx9c9L3W/7hN1YjxBI4nDJ5UTpPyqwu+2RoGF4H/t+lWZy8570
 fiPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797498184; x=1798102984;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8KZO/8WRMkZM2t6Ea5MpfUwzemoT1hHoQ09LJOijLFg=;
 b=jmkBF+An+DcaPMAqdE1gPemQcC6IUxC9BN8uZSMM1DQWNayP566yW9yP5U2kYvt4wq
 9+JnCLKLh7s2lE/yp0IMddzE12SO/wx2ZLzp4t5aCqa+uuFw0ojxzcBZwlToaaQmqIMM
 jV8/rQR0YWln3jvVnvfzWbafeD3ZK+u8NltzO0nOTSEwl8gugHMc0h4AkGIQWjwozPxt
 r3icaJE08vhq4R6wxXV6NL2xLGpXUIrlagnCcW3qdUcssT9SwqD/2u/HK7tHf2oPucD4
 HpzczO64FCoaBZJlSSO2Xz8iZQjYh9nYTH64iVF82hSwfKcM/ROTAX/XmxB82clGaGT6
 UshA==
X-Forwarded-Encrypted: i=1;
 AL+hErFJSV8FhGN+wzYkcb6Klanhnkg2IQaFYafy4s1cQlyvSFIqoWPVZhNKNyAStQYehx46D7WUA34=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEEyQRjS7Nuu3ADyPsxGDOdWOmWbXvqr42Acouf2K/U46B3ZNYO
 aZnHapDSoPgJsIZPUYn3c3gZnLkLX3IdOpmppaOpuulPPKDLJZsB2f52wGTij+Bmr/I=
X-Gm-Gg: AZFdTZdGsJUH28lR9YigTCV+dgiZN4JitKr8bWbvaPw7eNOGPU5beRSbj10YWrkyD3J
 SVe4tZP9cQvG1ienBClu3/OYqOXfT9ck41WQ7nT+RHMR9dok/Bgw0mmTNEsNXdTMSVSbGm6IX0m
 9SSggoTczge3HdHlEVqDu+fCHmviuUtzhYvkS/kgSe06jtR1Nt/FHJ5IwgKNqE/U/aP64hcamfB
 B4RrG/oW8yVzqdlOaFY+7xEJflm8RkAEasP3rrmAzw6AJoUdZMbQ3UJhpz6YoY2l42GvgsgahCG
 +uI3sOOL4v5WW8uzoJnceZN2zmy4OCHqsn1tI3JqqdL+F53sclnWQ3mjiw3u5NG1HsOCm4qAMsh
 +Fo0/NWSU+jDUB+FtG1rmRWgAetQsNTyY1w4OnB9j7GD8BvbAsMctuwUaiC+blEMAYXWteXQVSt
 YQre2ShD2didkut92TXak04xLBOuKpLTRjcUk6cVc4HCcwWPB4OuXFCWM8rJ4CoLSABA9fRinc4
 0cIamm2TaRqetYRef80BEd+ro8v5Rls+JBODlXl0ghcuiWU2emnD9IEXH4mpilKN5iwnODVbgIi
 xBSAwces1q00u48Pz4nUNN/R5iOPe0pCFWtBWfrueBOenDOLdXXLmNkFtpgTXgDrTkITR7v+UW8
 e8+JIEwnhQnfVT2x+
X-Received: by 2002:a05:600c:3509:b0:4bd:8248:bb01 with SMTP id
 5b1f17b1804b1-4bd9e0cea12mr19788415e9.20.1797498184202; 
 Thu, 17 Dec 2026 01:03:04 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec9c60c76asm371448f8f.6.2026.12.17.01.03.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 01:03:03 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Deepak G <deepak.g10@oss.qualcomm.com>
Cc: Casey Connolly <casey.connolly@linaro.org>, 
 Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Michael Srba <Michael.Srba@seznam.cz>
In-Reply-To: <20261103-lemans-ethernet-v1-1-cb7c648e5c78@oss.qualcomm.com>
References: <20261103-lemans-ethernet-v1-1-cb7c648e5c78@oss.qualcomm.com>
Subject: Re: [PATCH] interconnect: qcom: Add SA8775P driver
Message-Id: <179749818361.547364.9858692299834589837.b4-ty@b4>
Date: Thu, 17 Dec 2026 10:03:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Tue, 03 Nov 2026 16:10:54 +0530, Deepak G wrote:
> Add the interconnect driver for the SA8775P SoC along with the
> Kconfig option and Makefile to build it and enable it in qcom_defconfig.
> 
> Taken from 3655a63f9661 ("interconnect: qcom: add a driver for sa8775p")

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ingterconnect (main)

[1/1] interconnect: qcom: Add SA8775P driver
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-interconnect/-/commit/171731034b76f724bede10b9a347b9f017b4d20e

-- 
Neil

