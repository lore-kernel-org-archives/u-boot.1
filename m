Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15990606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 11:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zxir85V+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=ECl3C9IL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58B78606C7;
	Wed, 30 Dec 2026 11:17:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cIqSlkrZu8TH; Wed, 30 Dec 2026 11:17:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 96C9A606BF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798629473;
	b=eninJ26k6DiP7nXy7yUQMEjR9lNRYgYnDJMr+hKI+DdzW7Xim0d+UCCc2kJQk4CwP2/E
	 Wd9qtv2p6KWTvKlSfFtRYyhXBvvAwVOZFJ/7Zas4yGrjExBDJPGl6JUCE57wuFlj4uvrt
	 gRlPn8YVYvmcWmvmD57PrD94FLz+AAMBj3qQyQEFvNuBrKsZiEsK2Vm2NaYYLEspFoDmr
	 IdKHW5lPp/qJdtCIOKU4Fa6b25IZIIbM3zW9GGfbUNr5/QY0V9IQ2oxU2cTRvygaZB/0B
	 qsGiaH/ECAYEiEsyzAdDAj89TlIfUhbncndGz1C8xV1uUwZmloXXYHK6LGPvBHBL94A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798629473;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hsPnaQjefAmHQmp4MLkBd9GRT31nIZU89gbPw6BlCHg=;
	b=ow4MVyjI1ckJYVUAJNuQmUbz08mtPmXk8CoJjuJt/30kvgwDc8N89TV7pJ9349orwO0W
	 57qvfag5t4RirRrq+RWuZaWeScTAMgSF4gVR/G1ahdWsj0/DlKz5Yw8nEZMOYSucKX1pS
	 0s/ans7Tm4VlW/7OH8pyXecJ9mXptb8NI4V1FZJIkAvGMzncvEhGtS2HUIXAA9/i/DIvb
	 HAG5PC0o0P/SX58oAFYfLj6N/+mP39nF/4vWUbcMhzYd7VEa+23/Jo3Cs/d+PgCQLeQdP
	 rSn7dtgKDmDQAQnb78TRHihehq3W3JdxUW0gLkkrmH3wG03cbIxGYvk0y3vuQx+MZFA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798629473;
	bh=hsPnaQjefAmHQmp4MLkBd9GRT31nIZU89gbPw6BlCHg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zxir85V+2mi7xIJo//ePLutQvZKMrsmOahGkoXMVXpu8yjU6CjsMLFuZkfJXrfgGc
	 ByFrQm4hMsB6sQMa8f8Nle+ZicMuLbAx2OXK+Z/0e+wY19rN/NhocwcbV9bElpfgvE
	 cuk2KFmH37GmNjBb54s0eR9UdbwF24GKLfjFGlkpCxtvEOO6xqW1Tcx1jE5xNSAMk+
	 fMgZMZdbwxL4Ln4kNu6tWifC0/rwbxMZED96FS4w+j2vYDDUjyFnMO34zUE/4Pxg1Q
	 Sp6A4pmxmIBTuVNwuKrLaZGefnSPGaESZw7atgrtqYwkjV2AK429ztzZEB17Ak+L2c
	 NVl9kjXlizHCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96C9A606BF;
	Wed, 30 Dec 2026 11:17:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 76BF9106
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:17:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5C60A80798
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:17:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hFaLLvLzwVIl for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 11:17:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7032880799
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.eo87esf8fhar6w7=kzaudofdakiw=q130osmjvx2c7c@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=ECl3C9IL
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7032880799
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798629468; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=hsPnaQjefAmHQmp4MLkBd9GRT31nIZU89gbPw6BlCHg=;
 b=ECl3C9ILuSyfdrmtSR/h/dQ141O8hlk/BHFIp1A/fNMYkEg5WKn3RJFqImvRJTn9z1uU5
 SqCyPZ0MgePsiTayotlj97YOBYsVyb/cjpO9IE/5FeXgtCaxYkcFMmMC6vZuuYVlrQO7diQ
 Fje7Ol4+zZgsvHrdDSk4xon7UuSfNA3qClckuip9QMm3r3ZamKCw4WcJGeP6z/65u6BEcBJ
 PdfUUkKxY3P/FQocxgop5sVWCoEl3PYEJ7+zSiSsWIGFbjkLkbQZhaHsVClxxv4CBCVMHqT
 TjW7FLp0949MjkhKDsSziAKN4JR73bb4IM84/sNoolDhzG30TkS9gm5TMJPw==
Received: from [10.145.253.50] (helo=[10.157.238.111])
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xirga-FnQW0hQ1iwx-FXQ5; Wed, 30 Dec 2026 11:17:41 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/6] common: dfu: move pci endpoint setup to
 common/dfu.c
From: Anshul Dalal <anshul@vominov.com>
To: Aksh Garg <a-garg7@ti.com>
Cc: trini@konsulko.com, lukma@nabladev.com, mkorpershoek@kernel.org, 
 vigneshr@ti.com, m-chawdhry@ti.com, ccaione@baylibre.com, 
 michal.simek@amd.com, Michael.Srba@seznam.cz, james.hilliard1@gmail.com, 
 neil.armstrong@linaro.org, quentin.schulz@cherry.de, 
 marek.vasut+renesas@mailbox.org, visitorckw@gmail.com, anshul@vominov.com, 
 padmarao.begari@amd.com, daniel@makrotopia.org, 
 u-boot@lists.u-boot-project.org, danishanwar@ti.com, s-vadapalli@ti.com
In-Reply-To: <20261230055250.948122-2-a-garg7@ti.com>
References: <20261230055250.948122-1-a-garg7@ti.com>
 <20261230055250.948122-2-a-garg7@ti.com>
Date: Wed, 30 Dec 2026 16:47:21 +0530
Message-Id: <179862944129.370741.7497078720762572536.b4-review@b4>
X-Mailer: b4 0.15.2
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476spV6sCw-AC
X-smtpcorp-track: stH0dQJ3hMr7.WSgJxbYtq7DU.8I4hkAn0Gy_
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 11:22:45 +0530, Aksh Garg <a-garg7@ti.com> wrote:
> diff --git a/common/dfu.c b/common/dfu.c
> index 1af8194139c..cc297da14bb 100644
> --- a/common/dfu.c
> +++ b/common/dfu.c
> @@ -118,3 +122,53 @@ err_detach:
> [ ... skip 45 lines ... ]
> +	if (ret) {
> +		pr_err("Failed to start ep: %d\n", ret);
> +		return ret;
> +	}
> +
> +	return 0;

Nit - You could just return ret here.

>
> diff --git a/common/spl/spl_dfu.c b/common/spl/spl_dfu.c
> index 7d21bb4d16a..eba88246f0f 100644
> --- a/common/spl/spl_dfu.c
> +++ b/common/spl/spl_dfu.c
> @@ -48,49 +46,12 @@ static int dfu_over_pcie(void)
> [ ... skip 19 lines ... ]
> -	hdr.subclass_code = PCI_CLASS_MEMORY_RAM & 0xff;
> -
> -	ret = pci_ep_write_header(dev, fn, &hdr);
> -	if (ret) {
> -		pr_err("Failed to write header: %d\n", ret);
> +	ret = pci_dfu_setup(0);

Does it make sense to expose this as a Kconfig option? I see many K3 SoCs have
multiple EPs.

-- 
Regards,

Anshul Dalal
Vominov Systems

