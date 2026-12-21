Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1823C606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 21:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Mrl0MFmq;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=M3IMeHYa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E81B180AEA;
	Mon, 21 Dec 2026 21:19:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KunG2ZpE4fPE; Mon, 21 Dec 2026 21:19:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4F4AF80ADA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797887943;
	b=NadHf5r+jbKobvN2QoAJPZ5obsWjk00ev2GY32+wgqF2yzfqShLI5adjc/Heoj5xtcWZ
	 LVuvRcFhfK+/FGO8UI6BUaOPvh8n44JX7RSSjwCykZmV+Mvt2/L/lTA+3Klc8GYQ5faRT
	 GQgsxizr6fUzHa6KeC/eNJG9wqWVlTa+HjBlGRrEIFnXsNnYb4BsBLfetbUWaFdXczFKc
	 u3pOuoSF4W3Xx+MHprugCQsgjLLUwGsL0gLzOu3awWZQglKoB/j9R77POyeXe5dWbnla9
	 n3EqDYR+BHurF5EQaFtsEEJQarq2mcoYsigXFUdoZcLsxDjHryPp3x5wzIuWxnYpcrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797887943;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=chf1mmupZQ3jQyzXtm+rpkTUHjlepnr1wWSsLfaV7aU=;
	b=FlLnHRUScTol3n8aC/h3rK11QEczvBeoLLxkZ0WT5xY9LLaM9pTSFi40oRG4A/2XOCfR
	 187pDnVQI5HabtwYBuaWJ6I+NKokTCIJ70J+G/qOX0Y2yW2DQNxSAmzlQ0owAEz7kDGPx
	 LoyySldVDP8ZZnk4N4Pz+3g7/FFVtnEeJztJyB/4VlFziX7F69rg/6PdBBPwp8idI6M3z
	 KJEh9U0jrDON/nM99FPZQTBu5fFJwl5c2LUzR2ZZ7CFXon+XYw3QQLezL5vehDR9eukF6
	 ftDeBjCPkdvOOaSE2KElud89nozdsLmfchJ1tZpQTWbjCJlPIrFAH/b2KMkGYCcefcg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=M3IMeHYa;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797887943;
	bh=chf1mmupZQ3jQyzXtm+rpkTUHjlepnr1wWSsLfaV7aU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Mrl0MFmqeiIka/AR0w+784nuYvjIn07+yIZQF1omFxNNjuZTHv28Y/5+JJosKWpy0
	 sDO7KVhYh5/v/Oi7rWlPzI+Rukhkaa5PL5yoejbkz4f7z5EX7Ryx7uWv4z+PV9L5Wp
	 C5USeJ0ohjgU/odwv7xlxMOL/1aSm4D8AIqFyKX4a3RPWRoyWac0Ev/tOvt7CYwpVH
	 IOQlDLM2EWVj3pIybnv5NZ4oQot+l8QRZUvNNT4qAocpXJk7UlIIht44jhFxSObgtF
	 F1cPYqVxZzfVnG5w8s76omCSkk5AOPEB66yXb+m3C0PZVMgq5iUk3WE4KQxEHyEIG1
	 nTEA0JbotdQiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F4AF80ADA;
	Mon, 21 Dec 2026 21:19:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 96CDA330
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:18:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7BE7480AC4
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:18:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jZ7TzTudzuuY for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 21:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C7BC780AB5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=M3IMeHYa
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C7BC780AB5
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 21:18:58 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-6d290b10a35so97971eaf.2
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 13:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797887937; x=1798492737;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=chf1mmupZQ3jQyzXtm+rpkTUHjlepnr1wWSsLfaV7aU=;
 b=M3IMeHYaxawJYJ0HmF79fHyXQJH1iO9eV7uiHS3+4XNlNkBqxCOU5uvAsbZrDPzv2Z
 +eigLk7WjSeirbvQpsGf3Nj/irP3GyGgL2G9PkwSYMfGW1gyxR8HzbW6sD/roNSmP62i
 C7hSVfweROTacw+JcxDFtupYR1DksEiHeemys=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797887937; x=1798492737;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=chf1mmupZQ3jQyzXtm+rpkTUHjlepnr1wWSsLfaV7aU=;
 b=J/jJreZCoxfsUCcPLZpXemt2I5ixI37kIkzNzuEsDwIXMWTB11fS5+AunKW+4rCJ+G
 5KymqjgoIkHB/h7PVNYe+uPN7+BN/pQ4JbK/FbYFrRfMsEUHecrvxpBuXwwig8UVsCka
 cu30a3JvaJp1ANTXcIcDuf/H37uBn8EDgdu3qTOPYcmdOPxYreBK5XY4Rn4IuVQx3F4f
 McXRaVA9otWs1hiKtgMJj4MlvXQRatXZsXJGS1NgpZ1RfTIvS5xHw8myvqP7yhSDwfGd
 txnOPuF+PL4ykn0Ed6KSThMoLBgIliIXz+bMBQ4Ne9ea0A+3bMQQc/l+Ixr4PPn8cpd1
 U3+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFIeSz3yhPdlKiz6MwC8mjmSp7TEAYpom6Nm6PusqK/6MwLhBZRsH/TEXwREdLTny/NJXrDnXk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFz2+nSlX43AlqbBHtrDY63raMwT/PCfrfJHbru625kYqwHCVXC
 R+QVM/QcFf9FzI+j8TlcCGJLBE/Y2EzsPzXDwObNAO43yv7UGZzkK450rbce3FlySi4=
X-Gm-Gg: AZFdTZeswo5xFFiC/M9SZuYyRNsKo7NHCoiQXl4iMIYwWfj7RQOKbQTdfnFfSKjJWch
 JpfoRJXBEVFG2vx9R7TRySMHp73oFyHBCYc1LYDxVtoBoRJKlJ3MbZFrQIjLocdbBvjH+AWgUGR
 BVgt8m+0P9TrvJdnzvtRSHzt/KfPk6vlT0tNqqSl1B3UeY+uPZIgq2sDyGoWG9dS3L/Ikc0BAXx
 fOdhR5SQ98dyeAaYBM85ST1vAZAGyfB9mFwFJRefrYgnj0R6gyFRAEhurrn+fdXAqbVGOL4ru2/
 VWp8xEBTCmpnn+itF/yNdC7rtTnEIwtq3DCUi9L56lYq/jBpovgACnSkAZjGws6sVcVb/s0zqb4
 jkZXy/rirNjKnU9um/VnPIQgEkSiPKVZWPVmeDO7UjHzFkogqOkJBE8UIbn8JciD6yzhL9rgtrk
 lCedFq56P8k/bR8VrQzaJnIKPLtRxVGGhj8UdSBXeuSfUVI+J4qls980jN+krTr57nC1e/0zcug
 UBWWFyVuZTocD6Nm+DX4hwi8zTToLIzsgjiD09UAAG8OdQ355h7hF5k1usmXYd4qPPj14RrSRgO
 wltKs+RggzfPSZKxp5SfB81+X8hmAp/ITJ4yZPZBGM725gJlvSxjVoZf74EMW/ilkbD+ZdbYgEB
 truTaddVEQWFvnP+EcSHVQVARiIUOMcjikaoy1ndVc1pHgff/1o3USvkCqyGjBvVlbHpVLIudq/
 dp0zonbd99lFsCNaI7Vit2Afc3p9882amBaqUPHoCZioOoCQjnATIf
X-Received: by 2002:a05:6820:2d49:b0:733:a369:9846 with SMTP id
 006d021491bc7-73ab4988d89mr24511eaf.0.1797887937366; 
 Mon, 21 Dec 2026 13:18:57 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-866802b66b6sm296999a34.16.2026.12.21.13.18.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 13:18:56 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bin Meng <bmeng.cn@gmail.com>, u-boot@lists.u-boot-project.org
In-Reply-To: <ac9e4817-9da2-43ff-a73d-7987553bd476@linaro.org>
References: <ac9e4817-9da2-43ff-a73d-7987553bd476@linaro.org>
Subject: Re: [GIT PULL] Please pull u-boot-nvme-next-20261221
Message-Id: <179788793659.1862870.7556513106657890541.b4-ty@konsulko.com>
Date: Mon, 21 Dec 2026 15:18:56 -0600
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

On Mon, 21 Dec 2026 15:42:37 +0100, Neil Armstrong wrote:

> This is a set of fixes for NVMe, mainly for corner cases.
> 
> Thanks,
> Neil
> 
> The following changes since commit b931b651a1f0af844c8045fb6eb35c8e34c04630:
> 
>    board: stemmy: Read persistent radio addresses (2026-12-16 16:55:13 -0600)
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


