Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C576606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 23:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HfrR+EI1;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f2UutvF1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF8AD40672;
	Tue,  1 Dec 2026 23:03:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0byojZKOtLgN; Tue,  1 Dec 2026 23:03:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 89B2D408C4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796166233;
	b=s9XpmP4kLfpvGCJlPCvlEzr7x/4MP4DgOIuYWaflSwVy4DnlyRAYCeB0RHI+tHMeiZZf
	 gfJbU3krqbohRqyj2aU3ZhLX+pn+O005EfsQdxbwUxw9vqxyyjwWVfEBmi+QogyT+9eeO
	 idDq+ioGTYTKl3o6hVlgi/IV/VT1aOeRTSRHPOA8w+nQvntwDMoaEiyNQVJVP+YhLJ+uO
	 hW3rd09kb8PY5BVDB/ZgNdI4Myf9Y71IYxlE+5rwRjhPYBuGX3gg0bVWHYZn2KEpZymSf
	 ZXWViTyjvmog0sGBKXqPFFa1IhQc/oNwDklzn6rI1UCf6PGEUvMXM6btdjEgh1Wqj6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796166233;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XspdE5iBBAZYGSsvRJwbKPf4Py5+Ke1wEy8S3GxmN+w=;
	b=LB7AMIfkRyJFh7YEDwid84qpJJ2VLGAxIAIRC2v35VUvAuX6745xiOR1QT+57alQe94p
	 8u62zCFSFr8SeRvvHN8sADL+Ty8U9eauyxLKZMh+H9CHg9l4vZgFzKsVz6bi3WQ/tjKJL
	 hlTNqoSVwVlCFfoKrhuEDC86dqALgqZPBMnEZrLhy0ta5K0XblFsrCp+aRZW6A1PxULXg
	 pfMM/5wfOrMps5eedsCIdfVLxma+i8KIMYEy+4CxgGBQr4NtJbRavB6lnddhfQ89Q3q9N
	 K68ROuLwh3P19NPML+gGQMgs0N3TuDXE/8dN00xc0dzCa/t7nDodrFPX24O02EQxL9A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796166233;
	bh=XspdE5iBBAZYGSsvRJwbKPf4Py5+Ke1wEy8S3GxmN+w=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HfrR+EI1/5fTdtN9lkPQfFFwypegstbPcYFkscAmHaTfXOoF3AYhd/1Bboz7d9jcr
	 uBwkExJ2YLhVVjeOQ5GSTlalwPMgZME/kR/XAmUTs21jhdf97AUvlYkblV6jPtXurI
	 c35seFCoYnLRXjgMIwg3Af9DOmL/8Qjd4J+xhodjPVGTrISuF/MC4zo0HEafl/8gRB
	 rKv9vyliVToAy40HfzoRISojxp6aE+Od88YBRjn+ttNLF2z+JCen2/phIoq9QocUJr
	 aYfy02Cmpqf3Iu0gOGUZWzK3WYaMm/dLMMI9UDjCq/uag3d7SkAgtXBvzhq0+zNTtG
	 AGicWk0ROVuew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 89B2D408C4;
	Tue,  1 Dec 2026 23:03:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D7D8325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:03:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3ACA2810DC
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:03:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YK4EilP3jG_7 for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 23:03:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6F59A80E42
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c32; helo=mail-oo1-xc32.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=f2UutvF1
Received: from mail-oo1-xc32.google.com (mail-oo1-xc32.google.com
 [IPv6:2607:f8b0:4864:20::c32])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6F59A80E42
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:03:49 +0000 (UTC)
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-71ac9e15640so7929846eaf.3
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 15:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796166229; x=1796771029;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XspdE5iBBAZYGSsvRJwbKPf4Py5+Ke1wEy8S3GxmN+w=;
 b=f2UutvF1aubINu1GWPLS6PnNRdQ/r8t35uQV9RnBnXNqZLm6vsbv3Liy5xGVQ0qkSY
 PFmOSGrdGsOuwC9WQHwO/kUgCDpusjJ11kpOgpd2eMZ73akJiTlDG/ZOmj6ugFLqJANx
 h9IdDtgJjVD9eRmcARbfsnISkXF7T8s9pA2ecBVyuOTFmA1LfqLRQoQ4PQ878b6VbjYX
 u23Qnnt1NpOdxBFAmbC1QrKMStT27TAs3lA5tN0UX0eC0DCFwlXq+CBRYpFdmNtCvQhl
 7qJiQ6htsD9CaCmV6E1b2+rjt3NMLfonq9R1CSpvDJHEFzI6gu7dJUuk43f4ng95z+P/
 Vyrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796166229; x=1796771029;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XspdE5iBBAZYGSsvRJwbKPf4Py5+Ke1wEy8S3GxmN+w=;
 b=eIaSoM6eZ2vKDida1B2wOF4XqS/7nwG3J8oDVSS0Zdr6FRIIu1Jw5HhHKTZlRWsN0+
 fYfWN/9H1cYhNBq+hyG/UkpkwRRyJlRNw4C0g5gUKI8YfghbIHYgI9NptzPdK59F3c4T
 ny5mTxqi1OBd52SbIBKmzQURCqXcOLpXzrXMtvuZtDZDAMyXjxLp6RRo95B8NRags+2x
 BdYgWWry7YOMkNBcQ6ijsGpARWRWmdyjj0qL381LkvBcbsl0oNgNiuB1ERSSaKDl6X7d
 d9/VzGZHCr3GN6ts7yzPuG3pJRAl/I8fuvMsaBGZQaC7Stekc2jNqvczjA6NiqLsZ9Wh
 ufRg==
X-Gm-Message-State: APuU4Z+8IE40TDkctU+UJz34BIEiWWhNhGr18MRIOpu74UtdDDQRNdjZ
 1M9vPMz2domIICMYH5Vtk2onUqsbg0WsmjaPdZMs14yVNxvr82EpqoK5puNmIU7Yz2Y=
X-Gm-Gg: AZFdTZfWJKFzYoFYf+FP9hG+kNcXvIx2carfulxZx0USKZGaejsHEvayrbh4N3TyO0n
 3fjwrLYWr8Y3PXjnT+WeBbYNxyiEybaKjtaJKiwlWboW71QBif/dvo9JoNg6n1U2Xrs5HpM9Fje
 0hYwy/P6FqCvSbWRx5uapKKjjZHHdPHXN8tVUaaA258AGCaJO3QpbcteIoYTN6IWn57W2hetnvL
 /sPtm+t068cuYywlEt0KALku+foEvXAb2hmdPhcskRfI0wwiM+HcwdtGhPHbYLwgpxJnN8tqzTB
 dM3YiFPxi9+5+MbROAJwZPuZ++HDbITciJ59l+aH/2iszyTosSFGajuRFVa8QqH32Ngyu/M048X
 YHDY9rSVcFUCPkSFb/dyu8ZzCyImEiYrlOlaWAj4S3FfeLT6QLpRzE2hjYXE6x9IDmyLUOxTkEu
 ABp5xfsdDr2RR3P6dEeKqyBWzzKdkF1+/5hoRkVeWYIWDUQKRUsfrzfetQw1qqart7W+LXCFkeL
 y/FTsiGjUdpxaX5TIJRJkqlVIVoB4MIK6qXZE0lUEXSx8Hp78adtt/kdqk8VxOZTdjCbww+Rg+b
 hJndrCEwCr6u/vH5RQsJJyG7/LRZmm8Q
X-Received: by 2002:a05:6820:f012:b0:71b:77ba:bdfb with SMTP id
 006d021491bc7-71b77bac173mr20525892eaf.62.1796166228879; 
 Tue, 01 Dec 2026 15:03:48 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:7f4f:87d:32a2:1768])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bcf0794755sm32676008fac.10.2026.12.01.15.03.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 15:03:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/9] riscv: move T-HEAD cache operations to lib
From: David Lechner <dlechner@baylibre.com>
To: Hiago De Franco <hfranco@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Tom Rini <trini@konsulko.com>, Leo Liang <leo.liang@sifive.com>, 
 Tim Ouyang <tim609@andestech.com>, 
 Kongyang Liu <seashell11234455@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>, Zhuxu Ran <zhuxu_ran@zohomail.com>, 
 Andrei Lalaev <andrey.lalaev@gmail.com>, 
 =?utf-8?q?Jo=C3=A3o_Paulo_Gon=C3=A7alves?= <jpaulo.silvagoncalves@gmail.com>
In-Reply-To: <20261201-milkv-duo-spl-v2-2-23f9131f7b73@baylibre.com>
References: <20261201-milkv-duo-spl-v2-0-23f9131f7b73@baylibre.com>
 <20261201-milkv-duo-spl-v2-2-23f9131f7b73@baylibre.com>
Date: Tue, 01 Dec 2026 17:03:16 -0600
Message-Id: <179616619685.3054856.2580812903874199824.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=833; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=u7s3t2YpSHz9gWzpJebRlsz4UQE5+LYDOP9KhDrbMIA=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrD1JBx/YHpb3/vn8Rk6kX+kFLgbrE8JQJ3DSRm
 4Tp0dBrCbSJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaw9SQRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AsCMH/Roo+H843n+fnech+V0QroNSHDrR0QIiqFI+Aje
 zPVNZeJc/4MKKclubtpGQ1q24cyyxxS00TSYqKW4R92M7ynGul9hv5MOKAmyO+yQuofreSBzp0C
 MHvhqbi9Pt215B6gXH6IWTeBPbuCObJlftDXWg93qRdC44CF/mQMlbg9pWivwIgVuVoa+DvKRN2
 RQ8vzj9L5B4kKKlqGchZ2Te83FMumDrN+v99aSQaoCaeAB77dj6DFmAWb3z9KIzCunm7SlFodzZ
 DkAvTkLceIgClL8lvSRHjl3+FG4r7q4g50tXcsyP8ZRJUIereWawEMJ6U77V3ujl0waitrrLaeH
 NJ88=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The C906, C908, C910 and C920 cores all implement the instruction and
> data cache enable bits in the MHCR CSR. Move the existing TH1520
> implementation from arch/riscv/cpu/th1520/cache.c to lib/thead_cache.c so
> it can be shared with other T-HEAD based SoCs, build it only when
> CONFIG_THEAD_CACHE is selected, and select it from the TH1520 and CV1800B
> CPU support.
> 

...

> diff --git a/arch/riscv/cpu/th1520/cache.c b/lib/thead_cache.c
> similarity index 53%
> rename from arch/riscv/cpu/th1520/cache.c
> rename to lib/thead_cache.c
> index b2fec229363..bcb7c84c025 100644
> --- a/arch/riscv/cpu/th1520/cache.c
> +++ b/lib/thead_cache.c

Do we really want arch-specific code in lib/? It seems to be for more generic
things. Maybe arch/riscv/lib/ instead?

-- 
David Lechner <dlechner@baylibre.com>
