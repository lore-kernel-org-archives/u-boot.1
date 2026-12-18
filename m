Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556F4606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 01:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=t+j/9ELa;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=WsC1ScnX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89AE860F9A;
	Fri, 18 Dec 2026 01:03:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VaEntcZ0ArpL; Fri, 18 Dec 2026 01:03:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 806CC60FA6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797555788;
	b=mBPhY27qjmIzlZR9C7nfjy2+Sz4Or539p07NQR49PO+xjr8zCnMjC0ezeGwai4F1kVWr
	 gqW8V+v21sid+oj4Mmsb7mHjrNzk3Kvm0rY3fDrMZBOvPGTnOp2Tk061QPvKOYc/LEoAE
	 uGNbY/Jp2XGQ8QIXr/EmpHTFEn+cVH6rxYI5zysCoqlB62ZV/AGYlwCqpPXmLuAzldrRR
	 or55PaDZ+dS3GBqWntK7YVV6B7mgfYt7+THhFy/Jus0v07L/I4jQej5wjuvIUjqhhbMA0
	 T0KmmQv19tQX3boHD8/5ef/00GuPbuqd5fr9naZN8NkpT63zJXYBhJ5NxywijumNB9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797555788;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=duZShpCkfh1vEcPOOpm7huSPJIcg+al2mYxcPb5gIEU=;
	b=sM+YsUrr09DBJTSn7JKPBwxQNiPXERY3aeoDMFKWHjZO/ObIZ3YQnE0wkXVwVXOWGRq4
	 trgjSDx9H1J2kexWTL/1rpmLaiCQTDfKbd1W3b31gV5REBDsBmP1zckEX6xU/TMpyesqu
	 eRVnaCXANL2LTidWZpKbmBHvk4u/cIBmk5q67RwXGbHVoGsGY2irX6zjgd8EbeQhlUEcW
	 YWbGUAQQkprlG/J7cmYZgR3W9zy+MK3zCmViuWO4R+no5pkU0GKp+kOHfnqh0bJv+KQZf
	 Jf0HMSVcmu2zOVzXHABYxhyHIcvZ+qungPBwAxexPXrR1dDwuxFhXAHA7VGRNVJMjGA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=WsC1ScnX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797555788;
	bh=duZShpCkfh1vEcPOOpm7huSPJIcg+al2mYxcPb5gIEU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=t+j/9ELa7DYdig01HURFAg2byKCvtX/T41oQZ9muvP8lhr+q4JCWtBjrGbzEZco/R
	 h62JLnh8WdMdJNGLfPtbfzhjrYGvlWhdxlubKYkiNqDMEdt5/02KWZkQnx4azuWtOE
	 kw+l/626Tuo9elYqqHKE7g324qazcSFQtzut4aejxhzvTKH1Wki2oOdwovxMwRfzaF
	 /RoipRNqnNasYvAV3X1RYxFf1NsxikR2sGm1BGye0zeTLRuaZTPcTavi4B4kLlxIID
	 nDjHrJa9mM9rPyB4dimhCl5wu6MIIXj9IvKEMlF40p2D+IyqBD928lG5cisMd0MJB+
	 6NhmjS1NJ2vgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 806CC60FA6;
	Fri, 18 Dec 2026 01:03:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 90232111
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:03:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 80AEF60B8C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:03:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p_XbL0Vkbbh7 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 01:03:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A29B660AC8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=WsC1ScnX
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com
 [IPv6:2001:4860:4864:20::2b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A29B660AC8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:03:03 +0000 (UTC)
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-4adea5b7a2fso572958fac.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797555782; x=1798160582;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=duZShpCkfh1vEcPOOpm7huSPJIcg+al2mYxcPb5gIEU=;
 b=WsC1ScnXPxHKppaXUE1dqKqeN1ukISXaOKKJBxYvaz5oeUuSeQxyMN31ep9tHsxRyo
 +aea5/X0NoLmeNjIEvkNaVFiaCwgOLkNnvof5YyI/3c/SwuO0gQvUkEH1GbqZeRw8DLk
 zpcYEnlN1DEvUN/8I9P0h6L4ro1WO5NtJIsDA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797555782; x=1798160582;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=duZShpCkfh1vEcPOOpm7huSPJIcg+al2mYxcPb5gIEU=;
 b=IjPuGnLZW0fkqXA1fGp+y61HX4BXffGbVJrVgu9IWYeI1H5TTCUJN628kWqgRLTElY
 F9ZbRG7m5kelrbh5oEixt5ikzvylQXlPjYf+8j2OxuybiNZgeNG0kuLXRO1KafR9cCFA
 jVBTrJW2UloiFgIpEID81IZx+vWcIVtSgdYI0Z/Sw/PP5JcLnNIiHWqBBMLBhTZ/GUv9
 DDzmmN4Tan6BtFCvu0U9i/jk6EOsDXtq6QLWXfJF4Ligz+qg58Ha396pe0QVxoofTOdN
 yYuOeJ76QgbiF5DC/GA41lIcy/zGdKVWaoJ9ECxYdRBbJOI/bUFp76ajzq8Y7YnBM7qw
 7JtA==
X-Gm-Message-State: AB4q+uGLUb+yL7vxsZ1QjIvq00q5n8FPdpkm4OXU45oyIRHnxEqTp8gi
 8dGznCyPj56W2lMhaUf+6U7r+So/0C9wvfPP5+9IdweCsLi1eGwvvyeBovv0LZ/cyIc=
X-Gm-Gg: AZFdTZer+Za56xsSJfzT2rWmv4L4aQwjyLzetwn3k58E78JyAYMVBTlcwI0sdJQePt6
 ZdbKzE8cYVtajyXYLGIrLlxmt7CxIeV2pMUARyPmfpsx41XIubcEqooJ9L8OXJ4mIp1FhHSYYCC
 kN0D6QmJkWcpYJ6asTv988x/+iRg+UwB9kbwCL7srM7Uwwrrm6vhPCw8KFiNYeGV+zjEVrehjFd
 Ta4HKFvT1G3OIsevdFvFf2i1mE5u0czjuWq/oUC2xwlN4gnrR0gNxbl0YocpkBz6+kktclE1TOp
 6ok5Kc1JDti9tX4k+F7Fqugc9fY6YEnh45wbTduF9z4hRf+ZyGOYa83cJAOvF8rWWNOZNZtjaLc
 4DSMK9d7Hk62Ks+lQKmkPEesDyJi/4YFHszNbFA2XdPx88fIJXVRzgMoR4+QXTEtOF16IjKS4pZ
 Wz7XAcsowZS3TJlznEMDLiGKJ19ppYoogaGRTds0/kZTi3Ug41NMmgqmVKr6ecAtDFkVHb46yGd
 1vWvs69jO7jQQpjKITGvxN9q97qxyJhgfQaR6r+eWhCsHfbvqtk1XrmY2uLZrsMHvphwrscz2rU
 a3cG+S4Qnky8wrCBF3IDMEbOIQeUhKXk8NYO9CNq+35phyHPzDbbpuM1NtfC8ZtEVgaSGkOthDk
 iyrAivKHBHcQGWylCcltoBpn1aTJcOthBeaXNVl/RGPaDaXYgQhJHUe/OHw3GYyyEgA9HQweMDy
 VFQBAl+z/I2Vw5DJMavXhMatGnLiDs5N3zwuCb4ge5lQY/R3Cqul8=
X-Received: by 2002:a05:6871:3846:b0:4b9:fcff:51f8 with SMTP id
 586e51a60fabf-50c8986054amr3152526fac.2.1797555782487; 
 Thu, 17 Dec 2026 17:03:02 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bca08b7asm9135443fac.15.2026.12.17.17.03.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 17:03:01 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: ilias.apalodimas@linaro.org, Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: u-boot@lists.u-boot-project.org, sjg@chromium.org, marscheng@google.com, 
 eleanor15x@gmail.com, jserv@ccns.ncku.edu.tw
In-Reply-To: <20261127063620.399391-1-visitorckw@gmail.com>
References: <20261127063620.399391-1-visitorckw@gmail.com>
Subject: Re: [PATCH v2 0/8] arm: google: Add initial support for Google
 Tensor G5
Message-Id: <179755578125.1271981.14461010476300380820.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 19:03:01 -0600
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

On Fri, 27 Nov 2026 06:36:12 +0000, Kuan-Wei Chiu wrote:

> This series adds initial architecture and board support for the Google
> Tensor G5 SoC, referred to in code as LGA, and the Pixel 10 series
> boards based on it.
> 
> U-Boot is built to run as the BL33 payload. This initial port sets up
> the MMU mapping and DRAM bounds, disables the APC watchdog left running
> by earlier boot stages, and enables the serial console.
> 
> [...]

Applied to u-boot/next, thanks!

[1/8] dt-bindings: arm: google: Add dt bindings for frankel/blazer/mustang
      commit: 336cae4aa2b66c2a9c47a006bc387c7ddcdbbc44
[2/8] arm64: dts: google: Add initial dts for frankel/blazer/mustang
      commit: d1201fb58c4782ad4a11c9e87d10ba4846b4e335
[3/8] arm64: dts: google: lga: fixup #size-cells DT warning
      commit: 39af775dc661f026324a464482c2ff1478f45935
[4/8] arm: Add Google Tensor SoC architecture support
      commit: f33b9ca0706029e87bf475cb56aeca01f58dc207
[5/8] board: google: Add Google Tensor G5 board support
      commit: 748da8ead0619fa9ad97d4bac8b58e7bde66ee3e
[6/8] arm: dts: lga: Enable console UART in U-Boot
      commit: fa64cdab035e370dd47472fec08ba745cdd1d2f6
[7/8] configs: google: Add lga default configuration
      commit: 792ab70a7ac2b3e84b930ac42f54ee3547657489
[8/8] doc: board: google: Add Google Tensor G5 documentation
      commit: 0e90dc3af8dbac583ec0d43dcfb25a2156890d5b
-- 
Tom


