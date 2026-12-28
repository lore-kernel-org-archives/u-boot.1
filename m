Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8339D606A330
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 08:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nnX0A1su;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=OATiaamN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF22B403B1;
	Tue, 29 Dec 2026 08:18:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F0cXHXF8spNb; Tue, 29 Dec 2026 08:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2796E4036A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798532339;
	b=jpz1S+WZzez/R0OfpEcBTBMDa/ZH7nu6KsSCupbw1iBibeccx/LKdvMMZJ/ChgTA7FUh
	 G0Viynfi5JMQd7Ye10Cl66FNfo79tNCYnK8VDOxOEO8FlCJg9y+3GD2NBcvKuW/H2VQKZ
	 sJLzphYkISlASeWR7BtyeK6YuUC9VcY0uz3+YJPlz11boBpBztwMN3rt+R8YU/rEWJoUU
	 QdmdovwqmNzTpGiEdl2A3j2LorQvkCuHH96/wkxp7UR9ZCv6pGs3fpaZ2OYgtF0cuOupw
	 m6eNLYTNvl6GT6IVzwvg3fB9RPtUi0mdrFKLs2iwLa5jLrrWyfwthqnQzuQMAF5ZUMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798532339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fyL5oK49G8h8FqXYWNwXW4VTAqWG9cfu9KuDvI84aFg=;
	b=imsHY1G8xhU1O+4Y4O+r7B65VT6ZrPxVxXxQDS+MI+Qp8wO459LfG9DJcJE5H18eYz9P
	 jJV9Qw9A61Wc/Wq5IS6kSeLuqEUjff/GUmxYqMRgFrNu1Uea+Q1pQI40DOFFelOR08J9Z
	 2m9sZBFM98fqi5dPTv1RP1szHdfM7pR85Zw6KEqdoZbcq8YLTBA4hnM/weKjAQXI9hysx
	 B9SH/3ZWM4/k052cmLtZjx5EZh0FcGvRFyk08tEDOuUynu5VgtiV3Dw0QhQvaYWLlsc2h
	 gtiKatN6fjxp426xd4rr3eN1OIz/Y1ogavh6aDJJqAAjPmDWpCf+n8oGwd6G9iHU+GA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798532339;
	bh=fyL5oK49G8h8FqXYWNwXW4VTAqWG9cfu9KuDvI84aFg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nnX0A1supJSgu7ez2KdYYNnjX9cfGuF/MGVH6kPru3uYgIT/pvyQGrNaWXWg1kqLk
	 g2bvMkvzyTH+uFxwBltorM2ZbaVAzug0epUMiiKCOBml1Vp5mdcHbfR8YKXiNWXVJv
	 lnzgmVthY5+IR9fwxFI9Og27HQtd1svtGGWaC9QvSyWY3oUwRxNdPtKIzx9JI0xDH5
	 kktJtC0rikzBXTsC4E9TzmYuSEJdFh6rK0mQ4r+96rzF1d1iGJi701NoJ1JEmn6iSi
	 et19X2AhOnTPx5DuPexMcfYT7ojUd7xSWLJSvxs5JnVvwMpnLObWDLRsa6g9QTbYAL
	 0jn5mGpxsOxhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2796E4036A;
	Tue, 29 Dec 2026 08:18:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CAADDDB4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:18:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BAF6080883
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:18:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id koUSjbrpSxFx for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 08:18:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E494E80882
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
X-Greylist: delayed 86454 seconds by postgrey-1.37 at util1.osuosl.org;
 Tue, 29 Dec 2026 08:18:56 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=OATiaamN
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.gqfvy5oc1tg8v38=ybfeiyv9kv8z=nxurejdsabnhrb@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E494E80882
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 08:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798445908; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=fyL5oK49G8h8FqXYWNwXW4VTAqWG9cfu9KuDvI84aFg=;
 b=OATiaamNfqTFsZMF+O/H1hiRZviBlR55gLUUC8Q4V/BUzF8UNd4G9utkSAKpo1pn4I4d8
 p8Hwe51yUJ/fMaIJebm3tKcGrSKzp+3GTAXRAyJSjCbb6V/Zmwk7rqqzQF56BWTLPHFALaQ
 6Jt1pDu1cq8ckBoL54DvkEVltbUyZE0xO9SzIHk+nhB9CsLzRPuPjCNhd+ReN56jlfCk3UL
 t35bFIKvTFImmQuwTodbXMeHv9gRwFDGtiYr0+NI2PxSSHeXw5CY0uQjvgUUFiD+fDxYcFD
 7m1D61pA0KHPKQK8ykIe2FWE+6ns6ovquBxDm+tWM3ezrs4LTEBW6pHMD0Iw==
Received: from [10.145.253.50] (helo=[10.157.238.111])
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xi5vT-FnQW0hPklnI-4Qc7; Mon, 28 Dec 2026 08:17:51 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/3] doc: dfu_pci: Add documentation for DFU over PCI
 at U-Boot proper
From: Anshul Dalal <anshul@vominov.com>
To: Aksh Garg <a-garg7@ti.com>
Cc: trini@konsulko.com, lukma@nabladev.com, mkorpershoek@kernel.org, 
 michal.simek@amd.com, james.hilliard1@gmail.com, neil.armstrong@linaro.org, 
 quentin.schulz@cherry.de, marek.vasut+renesas@mailbox.org, 
 visitorckw@gmail.com, u-boot@lists.u-boot-project.org, danishanwar@ti.com, 
 s-vadapalli@ti.com
In-Reply-To: <20261222121651.2364425-4-a-garg7@ti.com>
References: <20261222121651.2364425-1-a-garg7@ti.com>
 <20261222121651.2364425-4-a-garg7@ti.com>
Date: Mon, 28 Dec 2026 13:47:17 +0530
Message-Id: <179844583771.837140.17586265535252817646.b4-review@b4>
X-Mailer: b4 0.15.2
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476sL2err3Dqt
X-smtpcorp-track: uM9vEkL1F7fA.331iwhR_VRXi.VKURdQA2EFt
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 17:46:51 +0530, Aksh Garg <a-garg7@ti.com> wrote:
> diff --git a/doc/usage/dfu_pci.rst b/doc/usage/dfu_pci.rst
> new file mode 100644
> index 00000000000..04ac401f935
> --- /dev/null
> +++ b/doc/usage/dfu_pci.rst
> @@ -0,0 +1,240 @@
> [ ... skip 229 lines ... ]
> +
> +   # Enable memory access on the endpoint
> +   setpci -s 0000:01:00.0 COMMAND=0x02
> +
> +   # Retrieve the BAR address of the endpoint
> +   bar_address="0x$(lspci -D -nnvv | awk '/^[0-9a-fA-F]{4}:/ {bdf=$1; ram=($0 ~ /RAM memory/ || $0 ~ /Memory controller/)} ram && /Region [0]+:/ {print bdf, $0}' | head -n1 | cut -d ' ' -f 6)"

I don't have a PCI enabled device to test but this script seems quite turse. You
can just list out the steps to get the bar_address in a comment.

Else, the docs look good to me.

Reviewed-by: Anshul Dalal <anshul@vominov.com>

-- 
Anshul Dalal <anshul@vominov.com>
