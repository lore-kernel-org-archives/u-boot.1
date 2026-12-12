Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE6E606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 01:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Uhyx2piN;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Bo+tTEoY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3F9B940C38;
	Sat, 12 Dec 2026 01:31:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x-_rq0TyqdsF; Sat, 12 Dec 2026 01:31:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2EB4840C30
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797039107;
	b=EyImwfqTXBL9HmNfO7u5+QOiMKQc4RCK5smaIYjphmKWdi8fkiC7gEPGl1pZlZMSDCqy
	 KRj2nT2wvimjuyRKUf4mTu4V2Ce2252kwTrIxz54Tjpzv6VRzOkL8KioofGLBswr0guEx
	 RPZgCQt50UD797j3VU2Q1cbVhdIZd5Fr2XGNxOdRCPzZqimHn8C2kgIlXHHtFprb0Gq25
	 EhN0lYp7DQQgrDuBAdK9G91Zgn0qYCVpI47Cuz26C9UCoaPQ2QRO3f7FbVn1itsCZvLNE
	 9p38+7u+3xdfVp10MU/qhNJ78PT8P0DokcEld4U5EqC7tEpo03KunAfg8sZSce2SqLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797039107;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:UI-OutboundReport:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Vp5WIwQObPvNBxsWJS7UsYQ4Bb4qv5up3jcZe2J0yFs=;
	b=smYQPlc6R1RSkrB7ZJyPqY/usUKDwS7WIMml62qk7vRUl/EIf+2CRS2ZCx/lL9++wlfB
	 5WBzG/sGSTCqePJUcT8wO5zFWY4rN6J5yG8eKv8xUIcAVxDIz1oq50S+aAPEUnqeRzo/B
	 M4pqDFZclFFCqh4pOg6md2D8kB7ot5gOJgOC5CrMmD6KDx5Gvd2lsGjspmFZUmAUs4INd
	 RzmFhTA1tAdyRl13dCFZRyeQn08dosGHhqfMJuWL+B1vNO8zTXZ9YNyayVesh6byffODq
	 i04P/ABfbTtZB2l5E3zn2T8q18Q1Axp4iFqqEZ5gv5pi/6Lzz0jxKrXLBAA1ScduyMg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797039107;
	bh=Vp5WIwQObPvNBxsWJS7UsYQ4Bb4qv5up3jcZe2J0yFs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Uhyx2piNTlJ4RJi1enlUDkZb2oGRela8/qrEkQeK9xfFd8kw+f2k+JUSsOZzlXFOF
	 zrM6A//MBVgizy3eQwgWht+452SMb+rYi/3NldsiLLgGcJCePQoIe6aa1q/LV/o7jv
	 rF9zUdKj+tPLvQSsBaJt/v5Wg/AGdvDjJQVCY1GTqgtUw+bytaoScCf9xIerzACqBw
	 rPPyWs0hFQGD1OWLW/ITORpuxVbvONFOofvkQcveA+wIY/EDQ96p47F8uVw1obeMj6
	 GwqOUizRRHvn6DasPPbBPGqIo4hg9qRVBA4i7yoRTqjDqT+l/sg4cpsTEAtQkW8uPJ
	 LEHPclaY+yvVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2EB4840C30;
	Sat, 12 Dec 2026 01:31:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CD1F3750
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 01:31:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B369F606CB
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 01:31:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D2_B3a1YD3F9 for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 01:31:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 23DA9606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=212.227.15.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=Bo+tTEoY
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 23DA9606EC
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 01:31:42 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797039100; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:jHWME40J97iMTRXByNc1/jmKWq7K
 bsB4jVwaQat8RUq3mWpft8Z9Nl7LyZ+C3nUTtDBhRTd+q5ZD0jynuMwDQq5NpFpP1Nc+47ZMnuf
 cBX4hm/WZP8sq3y6DgV3t6nArETfGDQz6KcMzrN9MCtgStbR9k67wOhd3Lig+FYHkpoyXaWegnY
 w4Aw1qggH6QmanfN2q7Ln35TcESGLCoklJDMFGysiuJ45owOxwTIGrMpHle5MtJsJryNwM5VgQh
 JdFtnyFuPdqbD8jfRDWfCqSTLnqxIi+5SjaXXBYTFBhHcg2UAW9cZ4SUVQUWPtZkn8fdndQGGqQ
 6FYK27VTX9gltw==;
Message-Instance: m=1; h=sha256: L0eUuY/8dEtoOPc1kQuconpBKdQQjFwZVN8ecjFwo5Y=:
 eflClDrcanbG8sh0qtLic8YiY5Hw0KPXt+KAl7HQckk=, sha512:
 zfX9xSjCMfW9/zCEzKcR0P9p5Xck1+qHoK27ucDykJY2BtCGQkI/TNLy6B8xekWM3ag602WmM34ln3GYT0xw0Q==:
 1ZgeW7rSdaVjPcSIARLMTRLcSEVN6OS8h9BNTRHfc448z37WNqn8l3FXimWbXqxTqXCpV8nZ0vLwgNJAYadz0A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797039099; x=1797643899; i=xypron.glpk@gmx.de;
 bh=Vp5WIwQObPvNBxsWJS7UsYQ4Bb4qv5up3jcZe2J0yFs=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=Bo+tTEoY81mwQ3g7T0DYW0bh60kuwhjgduOa0zUS/OE7TiOq0JEq5c9d1fBV4ETg
 tGT58lHOeXWVIvrW95FtRzwQvOI2HT3MQZ5rJK+u7GDUrX2NvwiGSgd/BT4zRrCyP
 K4bqgSOihc2NVN6/SMBgZUdFwyZ87fzyGJVdiuJCREWRtRu9Wdco6tilB+WyfpUyY
 zE4sT1/C5uAyiVv8LrPVr8d6gcLqnI6fYldqA7Dmd0XiMArZxpYDq2z45G63AHHME
 PGaMw5XhTNPlwq6Sm4ZJONgxiYEeSQDG5FrzYsIHuglTW4fbLY6cf14MQeO/ifYUD
 L5Ubejs5cmxlj6gS6A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MMXUD-1xtaM14AgJ-00Jc7Z; Sat, 12
 Dec 2026 02:31:39 +0100
Message-ID: <0d1e444e-a085-48de-a1e0-759721fe8ea5@gmx.de>
Date: Sat, 12 Dec 2026 02:31:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] efi_loader: show drive details in the boot menu
To: Padmarao Begari <padmarao.begari@amd.com>
Cc: git@amd.com, michal.simek@amd.com, u-boot@lists.u-boot-project.org,
 Tom Rini <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20261105051715.215560-1-padmarao.begari@amd.com>
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <20261105051715.215560-1-padmarao.begari@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:xd9YKcHNLLYx+9SB+23vwDhy3KVRWSIGR3KUcAF2CMR6t4UCPiS
 sA2vQkE/7sxSLLYN4mgCgrZjX2en86SzuvHE80ih+iy2Gz+nIJJI/2SK5n8r7zKrM6NogEG
 i6zBSHuPy1g43lE+YesFuYKtgKRvc4pG3i+61NNUttCx8f2pwRCA5epGjJ+NvAszDFZiMVv
 Lu82/VpQEHtbPAUUlcNNQ==
UI-OutboundReport: notjunk:1;M01:P0:ka8qtY+zv5o=;ydpnkKMhKb6jo+lckZD84X4IBMG
 J8lm87mz1VxZthx8NcRwC25KwuPclcE0A/jEPU463nQwKFFVvs7p9N0Gb7buJ4NBVy+Uib8Yo
 jsNOzMWwu6WDRz7ZJpQjAHa6Y+0P221x6ZINMqngsV60n2/V7AYjNar2nHW7MvsFEj38Krcgh
 bQNlWb/W70umZ98HBKocIq1U6eJ1iZsXRw96pt+xsFNkJgf4IHRSWIHxsFWL7Ngw2vrC5jlob
 3GBL0AbbEZ1q5v7MRZAuOtq0mN9B6EjT8SXBBAmhwAWQOj7kSdi8+8SlfwqnW95yQSskN4VvU
 PGYUr259Gq5IWHmid+yT8EpjNvxMRuZVabQX7j+txIudsAph5o40vxor3KtdbYg/TX2RT4V7z
 i+HtfvqIqn5qtP/w6PCjIDPnfJaKedYonj7+Rnb+PYg8RpYHxf1Qwpl45pdNDkEn0vHSMuhFV
 O4deSk7zoUMf7HcZtal3EhRDpVD/UTLkDTKlX6z2kGBkXtqBPDcMIdE6Gc/N43URiSDghEXRe
 c1wB5nfzpHeg0N5CXDrnCRh6UzfdE7ctFi+RFQQ1Lc3JUM4tGvJrifvot8DUuV3ANUXkCKe1A
 pSORV5HC8iEbKoqg+a8976u4jjY0JyZ84Pzwi3hmuO69HDmLZdzaDX4fLe4FFI1a/qhghftZK
 qNuZkcVAbcJvJghzg/bmr9uhf778vjhOeUc6iKjkjM/PomB8Ov5+BUH4lh2+kFvbVDgjH2QM0
 apM8a87Z2ItXQBPgVS7hXN1GcwwpFJ7BR+5HFT3V/Bw8tUdCbXWi66H7lGoId+na3+8EfNbWf
 OWM4dk3A0NVrhdQuudR/mNjwffexoyOd/8q2ST3PLrcmi3Z3FMoX3evw966Rmxxmb9Mff+weq
 +nZ5UYCMKNrQ5q78muCwfvSMbh+XmlEHErBeLu1mZGwnSYV/wam3YBVcONtVI3LmXGranLU+S
 nWGpjHJoaaDq5xFRKSpqJFgRyPvOM7Dq+QLhuVGwImGuG1pHT38Qzhim0yfpq5yVDes+ODI0C
 aHhxGtvdKfypDLPpf39/Dihizlv4soxznEbiL/3GQKW2AI6XchhadsW297MrcwhgsAgd5qOVP
 gDWovTSTJt9GO2A5KkUquygcpa1/YDPCYHtn00lbENqja/Z8wzjBO+SLQWO6m8onPvVHs2ijj
 BuX1qFwR88HsV0RRBFycEwNFHdIfhzA1/M3JiXhrYjHszudeDvRagOiulLT3hG32AH3jGkZ9c
 BsOpJofecexw5Jwgj2Y6OSpt+FbFQGD9x1jzH/el7ikG7VNsFQrJv0D3rxEaaqZJ7m3RcPxDP
 FHHO91Ww3Q/7iHMZhNu0qNtalMXBdLHxOPXuU1nI5qEN1LM/pqZ2J6tV7PIQBMVd5SdNHFXZ9
 6Qpj8rnU1kAffo3LkmsUqW3spmzxusVTAW7ksldYEido//aJExQ7EUE4ym2jJMtHSIVHFH6X9
 wtI5M+T4RpDxdlFcQQDuYVi/BAbW2QMUfjsPoorZY8Fau6CYaEuT1k8xUQlmFj/ci59QEtj/K
 R4fuZGZFiQ+/qMMJ8st4Rn3TC+RHFIDG+aIw+kbO213Tw2E+J2CtzweMk+1lP1vSM5LZFYsSy
 hRc5/uUDeK+WwkAY2Ra6QDS06IwPdQm2ZvJE3bCN5p19pQOMUnoHoxtQ23qfP1lQ3zORE1tef
 Nya/bihZWZiRCujqnZO7beFq82hWfDHxSu3YfVVCXZOa6x4NKz9MjYXN0YZ2HPmTA7hyR3UbZ
 eeu103MqL1SZL+flIXLtQV9XkZcUECGADAYddF5iDbIXwFXQ2OfJnOqXXr7dJ0Lpkl0Vv04ga
 HpN/Vri3Dcp2UwW/gzuwv7dOD84/Gvh75O+NJhRBy6gMyF9c6il+p3X7Gczvta1zxfdcMxb7F
 AwrfGYvNM4hajvdLMO+udqDen3Qc0XUSF1cZomce8ytjIZpzTFOF88XvdGxuaPYHlQiKbu8Cv
 eaIqAyz6OCcDoyQRE7BgtFvhX6Rod6X6rHbN5od6be56L+y/JM0ApTzVEe57hJKjMOAcILUTY
 F9ZPb1Ko/Nofp3kgMA+/gVUhA3cF3vj0GowHLZateGR9TIZH09tmAz/VEu6lNsi4YrTBM6aev
 I4ddqPzzbPiOj/66wrkiF4NKvfv/iP8Q2Bb2mQoJDDoztnhcZlgD3XhyfCyLGCBPtYEWQcrCV
 VFddNdSxaRUw6G1/nTeffgTCJaBp0+1+IhnkVShirhpxLcaqRNv0DvlzNa3gLSPjW6Q5w8NNw
 neB/hUOsvODLYZFHHb6weJr39hBGK85+ApO5YxFAcUz5mcXzw/vCz8EAF+8J4bo26ohR8sJpT
 ypP6K4aeri+lMHxWXcg9EFEp9a5cTTABRudGL0gtco20Yi88UsyEvvZceJLGgg+xKhHHnvAMx
 bAxP/CpAS90wMQ//cjK2sBOHPwpT3/aYb+5e0jJlrNDG9eiyILo7D76kEWQwCjLRPhDoEn96G
 qMbCdJpFPbSaMGbXBbOfmq4o1d0kqREGAJ7q6qNytW7H0ll0Fi1Emf02wedQhtXorGOJ8wFzO
 tyN+YTcaxh1gIEht9n6/avidPH6Z9CyEu6SROM1myomwp7Ni43y6mq9LWeocjkElcH4Z4WzEO
 dtgcUWutCRpIg9g1UHGqrzsPNCZfBuQbZGOPzSUTm5JuDRdewgtDqI4WXQboa4TvUFya56mQ5
 mfV4TkrWJ7QpONjELXjGGT3WFroluBhtlw1jw9BRzHOwQefOY7ZgMaVFfgDQ4fVTk41ut+qgt
 80ZmtgeaZlxI04hK23C0tAMP+1dFF/5I+C0LLB4wtKKKG2Gbfj8E0RNwgZ3DSNBy0SEegUj5K
 qkWOwMKm1CbJvqny3lLn2/bFn7BAG3e4eYadzsompRhlpYgc7aqYRjhUmvsrLcvPuIw7l1SZS
 lBvmqz+15hnVnBmQOuTPAzu7R+4rtLGcNEU1pKGXU1ZTuGfQiKSm8Ke6OC7e7OiOGLMmXVdX6
 v635WJqxGXZH1LLwOOd4xDgd2xDRl5xy8GVuljWA4sZclCRPxmJmMJwnrjOoFxi/BhaZk3qrF
 IuGBZsrH9nJ3ph8qnGQoi4foJjB/97toN+yj8MVwLZWxlI71sl/RFkkihRZKsZTbnmX6fMNzv
 I6OZl1AS0iXV4bf5dfVAwGcOVKcraRcQxKGpmmZprCoRcSIZkzgthwkXidldSdkqCSwt6FXCc
 rN5PaeoFAWrk5SteGNvsdQgzryYeCq623CWbhCS5N/a7jgQ4uPf5gzRj78X9F4k/sUkOpZV1E
 0T67dy0s/nQwYJD+XMddxqjq5SlTJv9OaklQst9hJrld4/k1hqwORE9kw8RcIUNR3d/+mcya5
 zYY1i3YtbsDFlmxe4F2eSEmdpIpOZbl7aerN0h4R0fdavX7JM3uOxiTwf4H5tpB2NSceDgHa9
 kzeu95V3dDLwCdMtU7zE/E/qzKNyY9e89s2LNn5JDQxXy6gKTH+Ua82o4NIlK0PQ/aHeCoot5
 CAZxXDmmnmxzfE4PDkU2aEkpcq3mfnuL+Nu+HpagLMK+LN+co7hT/ChCUzQbxwhR3WhEDo8ZQ
 lcEyIapSI8BQqjNf+fA9hA8o1bqKU/QF4m4PYsfbAJy0D6UugEc6rCUSPjKRJ/YmKIN8ppar5
 zTs236dcqguuYYUJT9pP9sc6EA8kSI8qNGZqqSaeoroUNZC04Vj8QftvNVeqlpD1vo2P1nyYG
 4S7OMaWX7gb0D+rdfJXcrVoHDA5K1hKEvssVjwQ+t/mRTIbDGh3jKqlTYnbwHJRMnSdGbFU94
 mAiKDoFZUFFOiNBwwez8sKETnp+yPSjPMvJZTGmkL9FOunXEMgGJjIR/1t3HAKfREgU9Xev6Q
 3A80KyaisPQfCmSNvHFUlR5ufa6QlUe14+kB3Gw61GGis1IAtLmpRZgc21prkpItQa4TD5O+v
 YeqAEX8uFYxOnVMAEHyxF1n2NARAIzsioU/X3lk058ZVPxuhk01l9eH7gwrhZNtMaVrUlFI0X
 8508OS+seL9s07eAvtx+qdU/aeAP64kPy9WWoXun8fuv+iDMtZNy2ubo3Y9+5u3Kiv7iOzEnf
 Lj7UnbiGbeHYaaQ18psPEacq0ZdwLdouUoUZIDFUBfOudZw1G/qrmb/u4FKZPvoWR+yA1uIJS
 aA2/wlCAQwWGqhkY9IVCVKeAPQfgpEpBXiJcsyL1NoxDKva+0p3bxjpwDgZAS8XfcAgvqQhMY
 NX6TPEmmB2CUCo8l9mwUNZwBhIURWwQCMqvD/lvMPgCTS4uqhh97tTM8dKjvgJZQGgdtQPH0M
 mryvEL57kRKYrZAmkse5y0/E7objbA3d7tkZ46KrPuraVRfWEgDilNnKP3DzOGz9uvAmWZIU4
 WLVSiRGzD4jEbH+QjjUyFZUalIYD/fsWnci4Hi6iEmJikUV3wuzZaIgoNMVgyTWjGTaKutr+z
 SOqebqpqXCX07KA4h5k9aSpV/RvckiBgytbxj/obR1pJKLYIQGp2rdjC1RssjT8yB/12KCVuM
 SHp8y/ysUsQGlvatqSzsuM2ZRTbkIQix6eZKXlna6BZNktw14g7uv5R987HnqAymbhVsBPUPX
 yc8yzLEFcHAfp5+dpUBR0pTEBEdazUgbtsH0WeO/clRBdaANYFoVzAO0DH2dWNR/uqPIzRHvk
 a4RfNR45bLQvfg5MB8KOJmPZXmfMQcRAz/BPJiMOZcIS/XFbExIKqsqYJFC7yv/lC+s8z37Hj
 z8tInQvVQoL99SEg1pS2uYj51wWrNfHklQ/UV3RJzkmL5uFm9fJDCJQmEzgKqxEh1bQaxhINu
 fTsZZy7D0/O6Hvcz2RMnHjVbHGeeT4g4YQgk6x4wHxXejLCmB9vCsrX4CB/UPDXdXij+6F840
 PyFFbjQtZipw0f8+dns4VC6YuMohY5vDqiuiBTW4qDC/IftSBY5f6RNg+S7DNl2F+nVOAwtIY
 3JFpHpKv52tXOVnNeu7FGVAsf2wjMtzECS/L4/dgGDY7g/BPiYdRRRIYzG+oy2bKW4WvmetHB
 qgxLGs+XPJXorllJc29TYClSZPs3jeYamD9GyQLBLUdPtm7EQyEPneZI0PpjtCBRjDK0CDc89
 /HS32o6xqdhNRtkTpg3DXOP7YV0VD45D76fO59ozCb6te+IAE64fhgC5qnBS9Hs3vWu9aSlwV
 6ID2jmdhkckmstvd+bL+b6xeOjw/KsX1olFjTtP2C8YW3WgGsQRBTyuPyIYa/Tk/Dvp8bGQoW
 yr/YfQ4uObbYRHlAD4P+WNSFFh6TQ5PUV5MgJOxt0U+tMqGEpbGeb3pBxH4zcNZKvbE/uatNX
 diPGivKKM48rAMA0nJKpCOChTngXcKQoYgi96Zu/nOqxzHkHm0PzdGfOF+ZTnZEO9asAxR0oC
 TAxYi6FwbMud7Rx7vGvcL6lrN8NoOuXFfcAp/Ec5FOyAENY1rI/pfcBVqb1DLyaMnClWicMqN
 HbWkCPzM0B17l72Lc3vmFBEdZ4eru7GiMAmVyUs6LVUOBV/VjIf0RPunG+yLax8nx+e5WrZpY
 jJapv4SbSGXJv75poBvRL1xnmM6OSmtqDRytJH7o0fSWAHGNZ4mOlN0Btz0mowC/4Hyp3AAlB
 6HxjELq99qs98Zglb9cxuotfO2rZXLjs2cPQfFIIBcgfNdn8Dl+8Bgr3de/8+1Jzil7SZvuAR
 tUuzHAdEWCl6z3gA4P4T/6C/XhEWUnpvQZyE636yBHjHkJpKzDIXD/coA6+YVAxULvJUmhOZ2
 OfeUVv3cYUBk2SOkPS7tiiYzPzKYtM7vFYZH6i/vY8dgLLAn7IeuTECbcS2wgOcr+/bc1UZk1
 wJf4RW3e+tXLV8d0gBTLVgl0a///JBM8FY0mClm3FmwDcdGsshuggBMzfE2xGxdToRHuTMaUh
 J9LuO8JfoL1Qo6cYiYiMbBgsIaGyDhbsuteAnW2q2nEMxUHt1NV3Cjk5bwrIizn3E2wlrvBz5
 /GOmlvq6CD6nNEH0fpbQW8927g5QpW0uCTU4UhAAoODzZ13jCdQF7T7Ozp8myQxOq42o2Q8y3
 v4yf4yX4f6KH2NJKBupYBfhroczXDoDn60TUN7JJow5jGNx59gRSJvBjuFZYj41xqa2QE+PYZ
 z3k4SgTEj6nBGbgw/5d5Wgev3tS5+M3Jvhuk2lT+sKSdHbKCicZhq/4gqbFf7Ame2+OIJwbyT
 7zsK7nxxurniGTpwSs8Oo9RIfjxmMPWQt6Xmjql1jwqO8jxvhxMpk+UKiaUCMo/mT6S8AfiQl
 G3x7LDgURd4CcJkqn4067CvmcU1G4/+zTPJLUTQ/6wp54ilKfyykLMFpSAYxPW2uKKBSrJl8Z
 PHwEWBCEp4NgipVqbVIlueUO/Xvzs0aMxRxHzBxrM3hQrU3l3YaFXJ7NcrjcrAsESkumsjWeV
 zorpFs/jtEUaKxf3GocRjlze87NeyNQrkbuFJKSUxvRn8O9sz0tmyYQy/+wMWpqA6/bstl0uD
 3XAJNvHJPLANAdN5azx+/FBPKHMvZZmEY8LyKv7PVz0zQ5/E5cJR524ikG+bC8dkrIYmmVlPz
 euiH1ZvqNtcUlfPL7l4A8D8q/p6aUvyL1fVjJF9GxzgG7DRIEgl9q5t6jmmXpfPoQmDlX2abI
 z92iXL9dG1nwaYhzsypjBIhA/rXB4a+4d9PZO1U3HVEq5VMjGk3gmTZ3fY8EUSM7GvhRxNOXr
 c/5e/RAEXzaq21llUJbeozlg0b3GQjzgaw/8s+s5wKhGEVFUzC2z7h/mplBcRtE+x+xNs8Jni
 UVpAAYKtbV1t7GCiV8EgDnTABmo5OpUTnilu3YiCKkBPmkGFbabfuWch0BvXJgfhYn+vMIP2s
 iBEE2RScqryDT5YwTYbudqeQA6+R6CkcGMrBJKt5sGZU6AzE0f4W6idadPBx27uEpAmZmvA45
 bS2n5zmeIaoyxL7TdvxJLQ0LjKeBstnR7gHiu014DgYrbLR8NpB5vxRoBewuh4ncjKZWHE0br
 MFSCc1zUmo5GB1F1lkW/nnWMkN05vipKcVaMlVlrLAvl0jyCe3Zw/IOSSXAQstJK9PtcMp9Z7
 XLvWnatw/wQ3FETncCb4XRLnmbk8lGuqlQYG4oqma2PHI0YRzGmT7h9Km2l3hUb7VY1BdaWvV
 bxHrpd+KXJ8a7lb3r2ZLU4ifx+BdfFwqsatM3KbBbfNn6CgASGGOJ6zdlDF74aGL7pB0h0eJf
 Ywwgx1SMo0ygWys6vWikgg8BuvcsmqQD18lni7pvoeEsKfpIiyNgCorQD0IhDqZQ8oLsQSD2R
 X4Yjj4vpaTFPP6j5E/+Zzy06kN53q3WSwwl1ZyNx2jEAbQb1rY2aAxldl74ypKcm+HrIZ3dLe
 kHkbnYqUcG/kc9wHe36Z/z/fZETrcMk7BwrptiDufFOrWA==
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/5/26 06:16, Padmarao Begari wrote:
> The EFI boot menu only shows entries like "usb 0" or "scsi 0", which is
> of little help when several drives of the same type are attached. Append
> the capacity and the vendor/product strings of the drive so that the
> entries read:
>=20
>      usb 0 (29.7 GiB, Generic Ultra HS-COMBO)
>      usb 1 (28.6 GiB, USB SanDisk 3.2Gen1)
>      scsi 0 (1 GiB, MICRON MT064GBCAV1U31AA)
>=20
> As Heinrich suggested in the v2 review, patch 1 adds a Z suffix to the
> %u printf() conversion, which prints a size with a binary unit, instead
> of adding an snprint_size() helper:
>=20
>      printf("%lluZ\n", 0x113000ULL);      /* 1 MiB */
>      printf("%.3lluZ\n", 0x113000ULL);    /* 1.074 MiB */
>=20
> "%.1lluZ" prints the same as print_size(), which a test checks. Patch 2
> uses it for the capacity in the boot menu.
>=20
> The roughly 100 callers of print_size() could then use the new format,
> and print_size() be removed, but that is left for a separate series.
> print_size() also works with the SPL and TPL tiny printf(), which does
> not support the new format.

Hello Padmarao,

The size increase caused by this change leads to failures in the CI:

2026-12-11T22:29:50.946117Z 01O+   aarch64:  +   rcar3_salvator-x
2026-12-11T22:29:50.946118Z 01O +u-boot.img exceeds file size limit:
2026-12-11T22:29:50.946119Z 01O +  limit:  0x100000 bytes
2026-12-11T22:29:50.946120Z 01O +  actual: 0x1001b1 bytes
2026-12-11T22:29:50.946120Z 01O +  excess: 0x1b1 bytes

2026-12-11T23:28:46.626947Z 01O+      mips:  +=20
gardena-smart-gateway-mt7688
2026-12-11T23:28:46.626973Z 01O +u-boot.img exceeds file size limit:
2026-12-11T23:28:46.626974Z 01O +  limit:  0xa0000 bytes
2026-12-11T23:28:46.626975Z 01O +  actual: 0xa017e bytes
2026-12-11T23:28:46.626975Z 01O +  excess: 0x17e bytes

I assume if completely replacing print_size() we should be fine.

Best regards

Heinrich

>=20
> Changes in v3:
> - Replace the snprint_size() helper with a %uZ printf() format, as
>    suggested by Heinrich Schuchardt, with documentation and tests
> - Print the capacity in the boot menu with "%.1lluZ"
>=20
> Changes in v2:
> - Address Heinrich Schuchardt review comments
> - Reuse the print_size() formatting
> - Add a new snprint_size() helper
> - Build the suffix with a single snprintf() instead of a chain of
>    strlcat() calls.
> - Limit the name to 64 instead of 128 characters.
> - Document the limitation in the commit message.
>=20
> Link to v2: https://patchwork.ozlabs.org/project/uboot/list/?series=3D52=
0652
>=20
> Padmarao Begari (2):
>    lib: vsprintf: add %uZ to print sizes
>    efi_loader: expand disk device names with drive details
>=20
>   doc/develop/printf.rst    | 30 ++++++++++++
>   include/efi_loader.h      | 13 +++++-
>   lib/efi_loader/efi_disk.c | 66 +++++++++++++++++++++++++-
>   lib/vsprintf.c            | 98 +++++++++++++++++++++++++++++++++++++++
>   test/common/print.c       | 97 ++++++++++++++++++++++++++++++++++++++
>   5 files changed, 301 insertions(+), 3 deletions(-)
>=20

