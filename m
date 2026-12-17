Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315E0606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v0Nrk3UB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0JwBqPu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F2D2760B62;
	Thu, 17 Dec 2026 08:09:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tdmIQDTAwwp8; Thu, 17 Dec 2026 08:09:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 569CE60B49
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494994;
	b=UZWbZNOmtYIIrPXVA0E9bOyyg0SvTkEeYL7AxCHwIJTRdJnvZHIMQOS3Yis8BB54j+W0
	 GjSRJnqwSLwp6OR5jH9icmb1SMvOf5rHqr0VztPFsRlxPw4QCpH2r0+TmpyDbfyAq9OKV
	 t7+9d4FC/Is/S9TpE9SO149gsT0YzL0+aXFBFjsInC2CnfqoPcFiMuypgfpxN0qjJP0jX
	 Ql0rkuTTIPGEOe8yN3yZxuURC2fol5BCqBEgSRmw+DyXhM3jHY3SAEWtRpiDK8lpxaYUa
	 qgoTQZFrXB8Q7ns3d0UF+XwyOWgdkQoMtWhcIvumo/FJ5w5L90xCC0R+jegurs4cqww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494994;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0/YE5D7ngW8SUGzOzqG5h6cw0+9zKQ+7s01HyCs9T58=;
	b=XoC1YwqXm9uW3iurt2xDXsIMoi3PAmDXUdl3TiH3tegfDRn0pX2GD1Wi3ziDm5ffWm9P
	 60p5EawQm7PcX5LSufqUVktnJ8YzNyonKEb83ek92xkr4f7IEKb+/c1fqvroU++y2fZ+D
	 RdOdC/YpIx3xThrsrRAHylB7D6sicwjtg91LjHgQXMU5VovkArf7s6gxjjaFBuDRrAfCM
	 FISC/GjActHDiexe+Q55ed5wCuQpp6b6r9Xn/KdoL4kEC2DOtCGZkASgv/VX6GRV0/K/o
	 WLkfZ6sQBhsbWSwJ50LkWTRt3u0R64pQNJnLCMpQ3iIIhhJ1j4Fq4ahJcQrjHBR7xZw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494994;
	bh=0/YE5D7ngW8SUGzOzqG5h6cw0+9zKQ+7s01HyCs9T58=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v0Nrk3UBWIx+zgYP9TsHqPfAlnEh5YapaTvaeBy/4FOFeHACwwyEFdcXsQNXQxw0Z
	 cTbralgI7fu66eTSPj2ISlSYG3fa8etyw81eQYB+OyKzK8SCj0mdz8ec9GfcRR/3np
	 18nrctQts91u1UbNDR5CELrOcJpyjEeogW5TK9kYLn6pWTLOHaxp5Lrd6yvDr2w2DX
	 fZwJpGOyvQPOgl3IrjgbLQK9YT3ClFKAwTdkUCys27NI9yirhslfsmhA4jckYK5ifG
	 J6EI1CRH/nzTjH4SiOPW9vCRWmuauQxld7K7l3DUjvRzxn1yG/9Vps7Ngm98qmMUUe
	 UfxWxFIFminoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 569CE60B49;
	Thu, 17 Dec 2026 08:09:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 21B24F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:09:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1216C4042B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:09:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SzLTQwjAxHu5 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:09:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 63368400BA
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=e0JwBqPu
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 63368400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:09:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AF232441E7;
 Thu, 17 Dec 2026 08:09:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A3D11F00936;
 Thu, 17 Dec 2026 08:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494989;
 bh=0/YE5D7ngW8SUGzOzqG5h6cw0+9zKQ+7s01HyCs9T58=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=e0JwBqPueY2ZrTHEgDp0+RL6Win/Xe6CVgAoRvHtxutXbCzYSOYFV09Q5+XdyzyQR
 hdm4Cv6L1pJCwxI2lHM0w2fWgMkEUf1uIEiB7gOvmKLoHuzxKKkGWunJLFKIWyiqih
 /YJpulKQlpgbVrCEQnRF0HcaWDeEAauHLXtUMAevYL5txZKIAErX4ZjBmdedO5MTdU
 UYJJKrLYs1DTcG47TyRZyz6UaqJ58fkrt5fdnvTOxN1Vp6kiXAbx0KZ5PAbrZah75y
 7wexr8lrWilC0m9GL8YHpGybM5WCTaB7nOUno8mlayz+aSX9GEU0dlERMJlEjmYwjG
 i0ks33PXlcmJQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 1/4] tools: qcom: mkmbn: Fix ipq5424 MBN version
From: Sumit Garg <sumit.garg@kernel.org>
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
In-Reply-To: <20261124-ipq5210-v5-1-b509d2b05180@oss.qualcomm.com>
References: <20261124-ipq5210-v5-0-b509d2b05180@oss.qualcomm.com>
 <20261124-ipq5210-v5-1-b509d2b05180@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:39:42 +0530
Message-Id: <179749498246.26825.144907369389866884.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=876;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=eb4EkPUXhQAaJ11pLRE6RZkvZD96tgNT7JixRkszsxU=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZ5xkErJ+vVtG5sUHT/2+m5qLT56aFPlvqtCVkIP7P
 G/Yv/Pp6ChlYRDjYpAVU2RJ/fpt2jahf7WhVid4YOawMoEMYeDiFICJOAkzMrycdHSdzZrbB4Wq
 W892vFjCcMD02eagHOHjqwXWTeWcqxPD8Feo+b/WZDuNact4bukkyRaUbk779vruznWMoWfmqa2
 Ym84CAA==
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Since ipq5424 uses MBN version 7, update the ipq5424 entry in the 'boards'
> table accordingly.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
>
> diff --git a/tools/qcom/mkmbn/mkmbn.py b/tools/qcom/mkmbn/mkmbn.py
> index e4484b539b0..8d2078acc30 100755
> --- a/tools/qcom/mkmbn/mkmbn.py
> +++ b/tools/qcom/mkmbn/mkmbn.py
> @@ -85,7 +85,7 @@ boards: dict[bytes, MbnData] = {
>      b"qcom,sm8550\0": MbnData(0xA7000000, 7, SwId.uefi),  # C8550
>      b"qcom,sm8650\0": MbnData(0xA7000000, 7, SwId.uefi),  # SM8650
>      b"qcom,qcs615\0": MbnData(0x9FC00000, 6, SwId.uefi),  # Dragonwing IQ6
> -    b"qcom,ipq5424\0": MbnData(0x8a380000, 6, SwId.aboot),
> +    b"qcom,ipq5424\0": MbnData(0x8a380000, 7, SwId.aboot),

Since this is a fix, please add a Fixes tag.

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
