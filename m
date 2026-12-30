Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECC9606A335
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 11:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XOD8xy2g;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=H4viu4VH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 16A424033D;
	Wed, 30 Dec 2026 11:18:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cN-21hGwTaGc; Wed, 30 Dec 2026 11:18:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5FD71402ED
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798629490;
	b=aw2C4TbULAUUA+yx8uN1k7unBcKe7OGJqtVHI+fbMe+SBvdb36HhCFPAPRIOjCRRAVor
	 2hnNyW2lUByv7AD14S9RIe4xNzrlrUecLxhjfk7HrgL/0zw/q7Oljcm9ifQt0Nt/C2C2f
	 DkZ4AIjE5RU6LDLtu1QwFDoj1vJIK56TgTUrrDEn9tmE6Rmjp3xkILdM4gHNmZmnhaVlX
	 iQtlmz8LbYUxAryg3y6pL9OyboiFNRWyD78R3D8YTeM4nICcngRPOMqj+u7693k0mR43+
	 wow0yTMfBvSgQKFacaxoG42EE/LR73RNCTweGeWaBl3AU4rmOSR48H9AHxzBkPOIS9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798629490;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TpvUgkaIaUQKeI/cKS6v6c2jaQ5k/8Jg8j/jprgG//k=;
	b=VTGq+uo/P5nbOqyR7AaXO5SVV3U/WsKzRUPgFYlu9MIBYflye1vfrKhKtMCG5LnbXYFq
	 BwbA9mbfKwql5wgL+pYAeWBZkYZZ3ouCx4nlF4yLS6OSYX4jIa0RpU4Enn6p9ELt2ZwkC
	 E9l3nZn28TelJlqV4Buko1jBB9iRiSw0sJEjZfsg+vMW7njkojCajQZZQKs8+hvyWYGuc
	 rZNfl6gsFMEO1+9293CBQRZk/lr7jwyrH2RPswmw3M0364TT39wEptBk9C8dS9JOorYSo
	 G3njwZdvUfAy/eeVyMnSihPQ0cdYU8fpaTvz2JaJsw6cGMvSSWfn3e/71jtvWRirTAw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798629490;
	bh=TpvUgkaIaUQKeI/cKS6v6c2jaQ5k/8Jg8j/jprgG//k=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XOD8xy2gFI7pwRX1Am1dQ+dekY6B1nkiXAP9rXxsBvePOwP/Z3ewntw/37AF/xDUA
	 s57Aacxt7OB2YdnGcb7FCgueXB1vxnvCgFK9uyZu+KPlxVSWmEc+8xjQ3tDhitMsof
	 KtGcFX9QeyW/nowysGwAEv17in9sO1+zxKF8fn1YO24qyLglKufjl/5MufCke7msSy
	 T/twk2MhIWQyok+b1oa0Z1XQVNqARXVI9+9xZy4dAdLczFLiRZRDGzLQJ8HzqjxIuk
	 xylksPBj9KA/onrUumMBSiYkV8NI+pzP9LOzohnwE94h0BdSN5IENIwC9Xz0Y2uY+K
	 uKaNHGI8nBYOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5FD71402ED;
	Wed, 30 Dec 2026 11:18:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EA261D32
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:18:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DBB4680798
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:18:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S0Pb0DrJJLE4 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 11:18:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2B0E5808C1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.g3tng148y17u606=ku3iyy8hmk5y=mcpnuncieuzr9g@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=H4viu4VH
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2B0E5808C1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 11:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798629485; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=TpvUgkaIaUQKeI/cKS6v6c2jaQ5k/8Jg8j/jprgG//k=;
 b=H4viu4VHuVf9so9013qkT5K0qqRYzZ/hDaQdQ2f8wX+JuovS/2YF6LdePS4osBlaUtBrb
 fXL+4Ps4cxocBvH2bZYQ83bfjwTERmFo01rP82Wag1vZDaEB8GFPW/ELevdnHW+9XiPljte
 QssEDe1K8pfnp3h5nhOSpyI1d9yoKRtBRQm4RfR1XE30mwoidMrtkqm2A2C2DTEV8FbZK84
 6kyPM9P7uBrUtzqmu69RU/XmuxkcSDf5eNRQBDyPectpBOXazIeU09TRQNCsIWpMFcWE9xr
 HjiSbhuBOOU0frudlP8WQx6wf4v1cTCSz2/J+Bv7gYGRmDIz18WYSoE5TgCQ==
Received: from [10.145.253.50] (helo=[10.157.238.111])
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xirgn-FnQW0hQ1iwx-Ghh2; Wed, 30 Dec 2026 11:17:54 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/6] cmd: dfu: add support for DFU over PCI at
 U-Boot proper
From: Anshul Dalal <anshul@vominov.com>
To: Aksh Garg <a-garg7@ti.com>
Cc: trini@konsulko.com, lukma@nabladev.com, mkorpershoek@kernel.org, 
 vigneshr@ti.com, m-chawdhry@ti.com, ccaione@baylibre.com, 
 michal.simek@amd.com, Michael.Srba@seznam.cz, james.hilliard1@gmail.com, 
 neil.armstrong@linaro.org, quentin.schulz@cherry.de, 
 marek.vasut+renesas@mailbox.org, visitorckw@gmail.com, anshul@vominov.com, 
 padmarao.begari@amd.com, daniel@makrotopia.org, 
 u-boot@lists.u-boot-project.org, danishanwar@ti.com, s-vadapalli@ti.com
In-Reply-To: <20261230055250.948122-3-a-garg7@ti.com>
References: <20261230055250.948122-1-a-garg7@ti.com>
 <20261230055250.948122-3-a-garg7@ti.com>
Date: Wed, 30 Dec 2026 16:47:21 +0530
Message-Id: <179862944131.370741.8906368240568646551.b4-review@b4>
X-Mailer: b4 0.15.2
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476s8ihn7f9z1
X-smtpcorp-track: fl7uhrHGwQSz._lWsksl50KLo.KDWYhQI2d1d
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
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 11:22:46 +0530, Aksh Garg <a-garg7@ti.com> wrote:
> diff --git a/cmd/dfu.c b/cmd/dfu.c
> index 46f0190588e..5f8414429ce 100644
> --- a/cmd/dfu.c
> +++ b/cmd/dfu.c
> @@ -17,6 +17,88 @@
> [ ... skip 53 lines ... ]
> +		}
> +
> +		alt = dfu_get_alt(alt_name);
> +		if (alt < 0) {
> +			printf("PCI DFU: unknown alt '%s'\n", alt_name);
> +			return -ENODEV;

EINVAL is probably more relevant here.

> +		}
> +
> +		dfu = dfu_get_entity(alt);
> +		if (!dfu) {
> +			printf("PCI DFU: entity not found for alt %d\n", alt);
> +			return -ENODEV;
> +		}
> +
> +		size = *(u32 *)(addr + image_size_offset);
> +		if (!size || size > CONFIG_PCI_DFU_BAR_SIZE - PCI_DFU_CTRL_SIZE) {
> +			printf("PCI DFU: invalid image size %u for '%s'\n",
> +			       size, alt_name);

This error print could be better. Like follows:

	if (!size) {
		printf("PCI DFU: invalid image size %u bytes for '%s'\n", size, alt_name);
		return -EINVAL;
	}

	u32 size_limit = CONFIG_PCI_DFU_BAR_SIZE - PCI_DFU_CTRL_SIZE;
	if (size > size_limit) {
		printf("PCI DFU: image size for '%s' is %u which exceeds %u\n", alt_name, size, size_limit);
		printf("PCI DFU: Please adjust CONFIG_PCI_DFU_BAR_SIZE to proceed\n");
		return -ENOMEM;
	}

> +			return -EINVAL;
> +		}
> +
> +		ret = dfu_write_from_mem_addr(dfu, (void *)addr, (int)size);
> +		if (ret) {
> +			printf("PCI DFU: write failed for '%s': %d\n",
> +			       alt_name, ret);
> +			return ret;
> +		}
> +
> +		printf("PCI DFU: write for '%s' complete\n", alt_name);
> +	}
> +}

Missing return here.

-- 
Regards,

Anshul Dalal
Vominov Systems

