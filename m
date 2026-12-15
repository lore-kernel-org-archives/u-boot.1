Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC9B606A321
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 21:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SssvFmHI;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=qZQkBJTV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E6D5940CF7;
	Tue, 15 Dec 2026 21:09:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4E70JAbpQsrC; Tue, 15 Dec 2026 21:09:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 47F4940D03
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797368951;
	b=Xm43+xgqgnJmmPlZKNJupYMKEq6ek+0VmgH/CKBvNlg5inZNZHFJhAqwt5oVCTmCILNT
	 ZEQNm+pZgPOq4aIrsVTUDBEpUMezMYeVcPj59twRSA/Khj8kC7zASRsrygyW0o9Te1doR
	 K1WTDGaFWSdRZR13e6z+VptKaD6Lp1gSfIl+tdclvva1E7ct6zu2W/WfP1WgMUpOvo8aC
	 y1T/7u93glGqusJlMTAc1cU0YbPqJkurwpj09e6Wlu1kg0MI5r1nOzvQx5esgGJND6taU
	 uD+I1c9NwxqM9eaepi4Wu2S6Mf4U81U8tPDESQJZw5oLx+npIisqI3hy5YHFe+oGMiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797368951;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5cn54XDc6TCg3ZS4zQByJBF4FrYnyT210/k2pk1HAKc=;
	b=reNETOOs+AX5p5XdYxpXNJNSMxv2KMbOIEkD4H2rAHlBvT6ChdWAChfZckDzy3TQR/mL
	 zbmzetlF7c24/hZnFfG1Duhe3T/I/Muw7eKjE+M/vUEV5oDuw8hCYrSuknzbAYqy6n5Ji
	 B4UqhDSFpKKcSvb25SZ5qYso6gKS6lD7w+cgtT4dY1lmjGJmPXKXdnP0hVhld5fkEuPQg
	 XwPV4otVOdDqZczJxQmszXT7pUDmIlRs2xsiG0GvDbbLktdfwK42OBLxv62FJFSBSRfKX
	 Y4vGYXfznWXlvYXA36IT/RfpekpCXhRL33rPHELWIHI9ptnoEoNe78CsrOYcU0z078Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797368951;
	bh=5cn54XDc6TCg3ZS4zQByJBF4FrYnyT210/k2pk1HAKc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SssvFmHIbt2GxCmcTutAYI18RoFbjX5ZlhDJGVlZ+yghQmTN7Mt76l6YvWE3FoD9M
	 DiBZA94A5DjiyP3vz5BU/5lC3oN/9f6QUr/bgSfr5E/ItmHw+5liLPl33llmPf411k
	 vY2pPhIjItOvbIIwIdc5Ia1jjT8PKjEGGln8kflZ43Bk8Fo1EcoH6SJcHTaIAAjw9i
	 2V0SNeU2PCxkxw5L7uY8pEpwmKF3X3NRrd29YDF0pOWs68hs+dEN555ZH6GbDAIlj1
	 2oIlomRGaQfhe3uL6wXBM6/isO24MQW2OruofbSfn2qI0rvcQseTfyLNrF6bo8gv/B
	 6N2Uhjpzsi72g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 47F4940D03;
	Tue, 15 Dec 2026 21:09:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D2A2372
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1D70640657
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lSbJ3FKmNieg for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 21:09:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 686DB401FD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::329; helo=mail-ot1-x329.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=qZQkBJTV
Received: from mail-ot1-x329.google.com (mail-ot1-x329.google.com
 [IPv6:2607:f8b0:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 686DB401FD
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:06 +0000 (UTC)
Received: by mail-ot1-x329.google.com with SMTP id
 46e09a7af769-8633b750a12so707424a34.2
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797368946; x=1797973746;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5cn54XDc6TCg3ZS4zQByJBF4FrYnyT210/k2pk1HAKc=;
 b=qZQkBJTVWiAmnbvkBNKTqr0DaiNM5IvOwSR9DtIY+Yas83hapBz2vzDlVxzqcNKxE7
 0NBFecfR4qZkDYXU1BzSV5Lq/NzKljsxyyKivKqY0OlUmaUhFIeqG5dRaZat9TfFVZ7u
 tzt5TbLUubLEHMBtgWQXW/2T9sfABq1gtT+Gc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797368946; x=1797973746;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5cn54XDc6TCg3ZS4zQByJBF4FrYnyT210/k2pk1HAKc=;
 b=SQnWI96h6HQ21AtWDFMjaIlDBgCMgPB7ARFxUIFg0C9Psu1i0YcnoGbWeK6bRoMV0J
 RP+XX3UdvQS8AK10BXjjiaDYwX4YPUVeslSr28eBTe5zgz1XmCSjnODepBeyqsRnSSYT
 oPfzNi53qPYPWsJjF3Zz3fcG2FI/x0nA4PidIFRBl7ZCINuRJxIphkOvFS4lwGKCFAZG
 9/dk2mckBZIt0t0AKnmIpLTWwZFOc6btvk2MxUKXgEVu4wcHiZLP0uzrZdxN9jf+x7bH
 uv5VKM0BN+yu1jWVQRWSSTl5qEwdJbHc4+mJ8Tx5EwTj+Z3tAfMW+eRSDo315FSm/Al9
 0aHA==
X-Gm-Message-State: AB4q+uEGQsVrPO9JOpNmfNHn+s/4MWsx4hbnk7vJYUAN8NGnaWDZAIbA
 ZgftEDU+bKHiUGQlA3TX7QenYZasGfB18MwoPeOBBWC9nNLzYj9GfX0IA01+sBW3svy8CNj0X3w
 xxPUeDQ6xA6fI
X-Gm-Gg: AZFdTZcTKTpxCxLW4e59Eky4xqo/HujXvSIqn3jawTgGvRxC/CVLcapt7j4scv9fSZ5
 YRFFdtW1I8kJhETTCYCBQlq3uKGqtZceecD4Yq2APqHjgVhwQ46YEmH4YVbXwp5VIOizofDRb+7
 BNlPdfT/HyVXtHn/NgblyCJKM4raqzoA0e/wv3sLSVCx7fWdAlwbN/lWnjJPPYvL47YAuFGyT6n
 ddX47ZMdzxqoddZvUgfBxUg6w+eMtj95cNSihKmsJeZcslELba1J6rLEQSSrrqFSKw+99t9LAs+
 6ssjgXDMMdYp2A19rqXBYVL+GaFv2UhoDlKb4lGtnbJM+dWFnTqygBTc5LMr+n+nsJ96/tZsC48
 tRSbnRiJuPc3q4x/7B3dv43ZN7XszgR5bhID9qJCZZtZrY8ftAIPSp/2XvD6lBZICK8gZErvd2l
 2IomzNBD+qq+dPoKiUI7H8v9kwpQSQB/zfNnKqzdYv2OH2TBq/4XcsKoWt4uBQ1BQ6In6FOImED
 wVKi+1UzRDwnxdrIEGFU3w3MCGrHwuflfnJbLg6+3o122QnN0fttmyjfS4pR6HJukOBTKh2Hxv/
 lUkY6zludNMAa7cTJN78jV9b1DJmkpzwY3FVX7uRl3rBEMzN5tOzbv1CMCoXBqf0TEZQl3u6zxA
 fo3sXt8cBEidrwULBwkF5t/0XkJnHLqX8L9H5vEijzkZ7vz1LBR9QGlLPornME7Lg0JXrVX31Va
 xqAriQ832qi7dMR8376Wa7+lL6SFMBYg==
X-Received: by 2002:a05:6830:640b:b0:864:5109:216c with SMTP id
 46e09a7af769-866196e2bdemr654836a34.18.1797368945844; 
 Tue, 15 Dec 2026 13:09:05 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86596142c8csm3049218a34.7.2026.12.15.13.09.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 13:09:05 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Quentin Schulz <foss+uboot@0leil.net>
Cc: Yao Zi <me@ziyao.cc>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
References: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
Subject: Re: [PATCH 0/4] CI: skip fewer tests
Message-Id: <179736894519.528351.6794112378789582618.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 15:09:05 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 20:12:26 +0100, Quentin Schulz wrote:

> Our CI skips a lot of tests, this adds some back that are easy.
> 
> It's mostly due to missing packages in the container image. Of course,
> the changes made in this series only apply once we have a new container
> image published to DockerHub and we update .gitlab-ci.yml to make use of
> it.
> 
> [...]

Applied to u-boot/next, thanks!

[1/4] CI: Dockerfile: add opensc for pkcs11-tool binary
      (no commit info)
[2/4] CI: Dockerfile: add zstd
      (no commit info)
[3/4] CI: Dockerfile: add cryptsetup-bin for veritysetup binary
      (no commit info)
[4/4] Gitlab CI: add test_kconfig_spl to the test allow-list for sandbox_spl
      (no commit info)
-- 
Tom


