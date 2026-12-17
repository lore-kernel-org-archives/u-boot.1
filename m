Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A20606A329
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qdBlKVtP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmXDizJh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ABC0D81F03;
	Thu, 17 Dec 2026 07:41:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ISKyOPFympbM; Thu, 17 Dec 2026 07:41:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F057A81EEF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797493293;
	b=c9hHp6CtlkaGA11upfFCWnwcf2SoUiyZSM/Fe0+a+AfHiwv8S6q4p6DiATctWk8PNW+b
	 Od825rknW8+aNDLTI5EWNWIAjhkCAi+81aSuX3+109nxmjHlcfJ2Z2KxhIx7Je/AcRCoe
	 CfMIa9wNYKfTKpcKNC5W/4AGh9zJWG/Fz90xWXjKYv46iKDxTuWDO/54PORPKe7JtC382
	 zbk4/zy8DzCxwPtcSk0YUnKAFdMLN2dWTgDEC55vUTv1jJrBX1wQVsbRahk8aDkWM2n3i
	 1aTfXlHingTLcUgHUvr7Yv9TAIhO72aDcbKgjLFV9vuSWiZsjLRiSXW0N6lWN22I9zA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493293;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MH1HZpjta9Q2kngacPS5Mi6E+/h84w3ub9OFtRlz0Mw=;
	b=YTvROltXaUzyDcc3UALKltnnCcbiw6CJUNAi09YudoxeAkF+xwuXl47onOnEPy2UgNfm
	 rsVegWDa/L+GWWV6TsAmIXPjSeYWSOj6gz9I5o+ILF5JNEFAp/o21GZi09XZzr0xSjiD2
	 wB0B2tzfGJvGriApw8dnqzV/aEy90clzRu14yU12iUIDgwevDavInXczMceLf/QoSAE96
	 dme7Kzr89jTdHacIJDHrZCM69b6i3xO+GyoMDsfsIIIfC3fI7cOu0hCtUWC/gBrhj5iwb
	 C4rAkyl1nI8Kjwo2anCM1y3Q0URofy7kKjBU+sjOf5fyKLU8/To2MQuaIhB58CxRa+w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797493293;
	bh=MH1HZpjta9Q2kngacPS5Mi6E+/h84w3ub9OFtRlz0Mw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qdBlKVtPDxuNsbsMKofvfMydllbJElqL7EmL0/sNm7VK3C9x6NoP+/wZQlA0PyDSE
	 P23ztEAhX+8DPoFTF0FworupZ+b+fVe0i1We42aC25JArXrgotCypO8NHE1wa2fGMT
	 C0laXNlHw5MwrNSMiOhC5tWKgbkZHjtE7AnH+gErsFYOtI24PCMb+uCv11Oq+JpCfj
	 5yMe4h0VT8BEXdC0TP/CE2zeVr3GJttXNyH5jw+j0UHEMyfw5JQ3nQGQ9lqQ+v4atj
	 lwTCIvrFHEAwRIgbDWJP3J2qkTC/7NWcRdEfg3CszJsyGNFNkUOQ2144F67BG3XVg2
	 vVYg6kEd2JvNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F057A81EEF;
	Thu, 17 Dec 2026 07:41:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 476F125C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:41:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 44CFD40201
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:41:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gwnURqFE0EXY for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:41:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A1D44400BA
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=NmXDizJh
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A1D44400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:41:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D70D7414F8;
 Thu, 17 Dec 2026 07:41:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81ECC1F00936;
 Thu, 17 Dec 2026 07:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797493290;
 bh=MH1HZpjta9Q2kngacPS5Mi6E+/h84w3ub9OFtRlz0Mw=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=NmXDizJh2LX0OMxCwiiwkFFi24kbUIvCf6+UOuBLJZmsG/ymbJzL1tWe60uVFDyxc
 zKKafHRPVeCsqGi8rNxbNdk1mbs+UXzAscHKFCCDGTs5d0ZzEySiE0VK2Vii4A//gh
 yK1dPygHSl6hY/MDTI4euw1nTdvngGbhLrpRwGu5LzIWf8y81JkignvIutdf2b8k0J
 T58mHW2ZWrE6HzHlx7F56EZVnpg1urn3GQgnnS9cu0tNq8eP+6zAMrz2VQJ8qTTfsM
 KDB+y3n2+d8qy3iLhnuqx6Kxyxq1xSp1zqAFES1wDN2rs5KvL+For88FjlKmSZnKaP
 RW+c1oNAjGpPg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1] iommu: qcom-smmu: derive used context banks from
 stream mappings
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
In-Reply-To: <20261126190123.591256-1-aswin.murugan@oss.qualcomm.com>
References: <20261126190123.591256-1-aswin.murugan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:11:24 +0530
Message-Id: <179749328434.26825.3831228283267246265.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=942;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=5Prhv0OpjemVEppoOcCkiC9y8OGd6dlWQNo6L3VmO3s=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVJ6nP6lX+PP362stezPuX7E/lvrV24/6lHPO1eEu1F
 ohNYzZc2VHKwiDGxSArpsiS+vXbtG1C/2pDrU7wwMxhZQIZwsDFKQAT8VdlZDjg3vpscsnJuTFL
 Kie8T98Tn+I2teewn/KF9omp0jUZgdcZGTZ3sGR6aVnJfA7+9V0lKN93Q6H7Txnb8OoEo/uPgyf
 sYQUA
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

> Some firmware enables the SMMU without reserving a context bank and
> leaves all CBARs programmed identically. In this case, CBAR contents
> alone cannot reliably distinguish unused context banks from those
> configured by firmware, causing alloc_cb() to incorrectly treat all
> banks as busy.
> 
> The stream mapping table provides a reliable record of context bank
> usage, as only valid TRANS entries reference a context bank while
> BYPASS entries do not consume one. Determine the set of used banks from
> the stream mappings instead of inferring it from CBAR state.
> 
> Also extend the stream mapping debug output to print the associated
> S2CR type and context bank for each stream ID, making context bank
> usage easier to inspect.
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
