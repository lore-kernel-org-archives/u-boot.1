Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7084E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Lh4u8L+D;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5IlQQeL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B53460EE8;
	Thu, 17 Dec 2026 08:23:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JGE6Zjm7-J2Z; Thu, 17 Dec 2026 08:23:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A1DE360EE4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495838;
	b=ruHKscC/YMh7Hl+tihiAaVLpCxQ/lt6w9+BwNvyVOUHpMvxz6jySOIIWFNdj1Ok+V/TZ
	 VIUDtaGemkFG30BWc0IIpx3urcRoMl+GSk71VgUWKFLNq7YtjaHiZRPJpdxm1Jvj47Efy
	 uyTWIcwWtLjARWc1q27tC6d9rn9yJW1XVkcP6xjGydIgtAFfnxSOyOAnN8GxKAJcYaTKd
	 H6JSINnK3FBO7o3q6vSmhI2vxiJzUuLNwe8rRSXCgGkc/hMDiMoBdFaRzRpLOariCsBJc
	 BNmki6I7ld1Zf1RJ8/ZCHWLpPfH3ZvFDBg0AhV9rKbJJM/PsgB8DcOG8yiOAyWFFD4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495838;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PcSmDhmh1m8rqE8MY2AdRS899rH2DA6DUogAEPV1zR0=;
	b=Rz3El26mJIP1J7mL40Ux10eSkOrte3Tq9/EnITTK2um6jAnzcv9MA2h/XLFxOZABKW3Q
	 Mv3RRC4Hwj+Cip+Vj/urWySo2uegzHayMgi56XTCkegheEoQWoB6Y2t/scquRekVYeR0s
	 5v8+ck/1kYAHrIJFB3PDUcpnUQehqr9J2tOm7dIe+ymjHrlRNaDTIYuTqpBVUK9b2r8Wi
	 RcJCC6zgi71cxYVCM0VdKZVHFYKlk0z1oholW3n+ylv4WH+YZaheHutNW16uWf1kfGeRW
	 6Uol9paZQIOidAcetyTBx/H58uGuECt+scslh6ElseYqr97Volx+UMX0+BL8vxNwmMw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5IlQQeL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495838;
	bh=PcSmDhmh1m8rqE8MY2AdRS899rH2DA6DUogAEPV1zR0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Lh4u8L+DhMDuni5r+MHbUbdJwkUa2AgHnaalP6asDHxfkek9dxy2s5GkyeewbULtD
	 jnLhH8H6iI/NBN8BYsWBV3KDcjM8OCLN74zgqj0g1jMQO+muVHe+9qOmcL+Mi+oFqc
	 KrD+7pSEpL2Xv9mCbGOpPCRTq0T/chxQH+rFY5Ygsd1LshLCreO3540MTJ3Kb34U8y
	 YNrljSBicfN0SXByPj8gbWeIEJ29Z7LwHrX5UbRnU99SPFZ8A8txp5/5ut+6bmzvME
	 iw0S/dD/D1ePaC1SvtZ3kurlejNoaqtXAw1sry/NNl9FObq85NZ2lZQ/7Nygk2xLZv
	 7O4ObwUDtATXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A1DE360EE4;
	Thu, 17 Dec 2026 08:23:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 65B7C25C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4B23160EE4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O_zmrGbrBXe1 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:23:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A0EFC60BB2
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=j5IlQQeL
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A0EFC60BB2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C25CD41341;
 Thu, 17 Dec 2026 08:23:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108741F00936;
 Thu, 17 Dec 2026 08:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495834;
 bh=PcSmDhmh1m8rqE8MY2AdRS899rH2DA6DUogAEPV1zR0=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=j5IlQQeLvQ5ZkFU9d5PI7O9c0XXKKTnpM7E2vjW+ujTuKH1G1ITLIA+xnsQu8ZLUh
 VY4g14CxpsmV8rFC+6fUNGP1mDKSeW8cn7SoEngfgDIu/AtDSN0M4sipNyNta9UMZd
 4/7IHmJQ2b8yyAQUG3IjRqRVFLVhcceCyeHUZ3dYF96NcMg6LGCDLXOCGKKN+z+P1u
 RyELqNW1ZesDp2/TAo9Rcf95XPOVAEJJXi3RTFK6fbYcLQ7loIhxhucLNldEUUNGRc
 MAgvt9tDTpgq4sj0UStig/3hAD6ad9lUKV2dLkko9f1vUJSqO61dWhBzmCGXZMMyRo
 xZ4f+1R8/GLiQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 4/6] soc: qcom: add the RPM resource request driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
In-Reply-To: <20261214-qcom-rpm-glink-v3-4-30ae1820a81f@oss.qualcomm.com>
References: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
 <20261214-qcom-rpm-glink-v3-4-30ae1820a81f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:53:30 +0530
Message-Id: <179749581017.26825.16864577244674277030.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=688;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=n7Bxm16AHeccQu8YWsM3HejnHaTLnPlWA12CR/mVr8w=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV53CEnF/pOEV6g9lB0ZwPzw5O9wmrDvdInR9QJ6Q1V
 7bdOPx+RykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAExE5DMjQ6fVa713cXNYzmec
 F93feuXmrRxepe1bY+tWJzB1b0i42sbwT90ktVYoUX5eTcvkwL4nfpycK6xz+ASKOJxf3CgV/J7
 KDAA=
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The RPM of the Qualcomm SoCs before RPMh takes resource requests
> (power domains, regulators, clocks) as key/value messages on the
> "rpm_requests" channel and acknowledges each one. Add the request
> layer with the interface of the Linux smd-rpm driver,
> qcom_rpm_smd_write().
> 
> It only uses the message channel of its parent edge, whichever
> transport that edge has. Only "qcom,glink-smd-rpm" is matched for now,
> as no SMD transport exists yet.
> 
> Based on the Linux smd-rpm driver.
> 
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
