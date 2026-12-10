Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F020A606A32D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 18:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gyLpAVUS;
	dkim=pass (2048-bit key) header.d=osyx-tech.20260707.gappssmtp.com header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y6jLCBeO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C9F2860B60;
	Thu, 10 Dec 2026 18:20:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cm-SOWnF5j7u; Thu, 10 Dec 2026 18:20:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E6FCB60B44
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926832;
	b=mZHsPuw3wjMC2oF43S7D0gjPKgPiy3gWNQHqhLmYkgsHNt76DoHu8zXvJRAxQ7J7f7Zv
	 1qIYWqAl1DRXNDfMxQjPfr5ATK1cDf3arikWGC6cm/4+q9VlngdikAfTnnM+4Dc073Dic
	 oE3CRGpqVBnMFbJ9NDsmAwTnN3Hjv1/JqdXe3tzFVzxQz1ZGmvwRkhnnvKndcpHkwtNHq
	 rwsYd+mYEP7JQha1+fyqcSS1JDy5JvyEwWSQ0nSLqDGD3sKMIzcyMXvN/ekB89rF3bWKp
	 qZasYqIY26RTcMgAfk1czu/ES2eEnTvkjsMa4t8uvHLrDr7TnzBmgqnTpLJbsreSwDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926832;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/RK0qs/UYyTEq3G4fT4RztGbVsW8EjM8eMjQBhst1wo=;
	b=PFlUiyvIDBNfYbi1HWVYhswIOIv4Y3rH1Mb667CsFZuDD9Kt64YJ9UB60ZAZRQeeRkOc
	 GXDPkg5tbqul2HOjUomN+NrMeOQk7XQda7MDMvKef1kgSjdnXsNnEjjfwTO33ozxH+HH4
	 Hvk5/ShDaLdOEehLBM0KAyvHxSlMeyvH1twu2uf4De+YH2s3/J45r7qbNxKYN94Hbq88A
	 UMjVfmDrZgTCOnmBY9rAE/7rWvCqZ+iSK8HtzUpF4eCmIMKXP2s5y4NmEkZFqrrunTSGq
	 B08FYIvjAU5gFEace+fpyy6kmUWQSKgVTnP3YjylVEBC6ONh3qI6cCwJB7HkxAsRMdw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796926832;
	bh=/RK0qs/UYyTEq3G4fT4RztGbVsW8EjM8eMjQBhst1wo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gyLpAVUS/PcvVsKp93/9tpGqSkUmN0Bk/8gRiIrNPqgQzV5hLVzrSo8dwERAFZm4+
	 nHvvODbJsNiCMbr2TNPVtWP7oGCRGiBsMHoNttq5NdHqM/RJHR3B5263BpQzXz3TWR
	 jxrySECSawKEAogvZPRIy5fQTiy+zxu/4RhZYM9obrhCRi0MHtEa/LrhyOB9wVvAZt
	 YGxHizbw03v6AgnH/4+MUzVdHX67cWkCpkiASNw7hyjuQreXPlwP4UZvTlBom6K53s
	 hOVRkJ9WM23l0KrPyWfZ0tPoYi3K2wulYbX17XsPnCTR4RU/gnXxPIeifgXNvGmUd0
	 4bVb05T1yYdIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E6FCB60B44;
	Thu, 10 Dec 2026 18:20:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E6D802FF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:13:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D8913400E3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:13:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e0W-OXuOl3hb for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 17:13:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D388D400D8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=jpeixoto@osyx.tech; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=osyx.tech
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=osyx-tech.20260707.gappssmtp.com
 header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=Y6jLCBeO
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D388D400D8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:13:46 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-491846221ffso2229470f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=osyx-tech.20260707.gappssmtp.com; s=20260707; t=1796922824; x=1797527624;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/RK0qs/UYyTEq3G4fT4RztGbVsW8EjM8eMjQBhst1wo=;
 b=Y6jLCBeO8IExWddtdLBKLFwY05KYBB4GCoAo09rbygFE9qz3sZXP2UkKq/MVaxa6gA
 hSeDa0RPGvjmwXUKGbwIPWKoFqLYe2QBxI4n8BLO6Kf6YUl9H2loygoCbuiZTubSQudZ
 CezMh+1K/Qy/PaDIAZxiv4ToxToY04+2/e7OKadiLd2Qza8A7cGkz2Rp6BcOXh6zCw+L
 Xy2sr/HGyArqgH2QuuyJpp3Lg2rqAFRpwg5VGW+L3cqoKWbO0kFEGClsiamSyHvK3jeg
 vz7++XL/hE1wgLBuZd06rSAsMgV5ky+hx43Jcb2bxjbmi7Kh/W3ZNA6LhuiO7qdat7An
 UEdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796922824; x=1797527624;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/RK0qs/UYyTEq3G4fT4RztGbVsW8EjM8eMjQBhst1wo=;
 b=bCHPVA2r04ZCIHqTfXrYkcjPxBsDwWVCGDqyC1/kO9WSNY9MM1seOJqmk1E8Td7BLG
 LASBZdszBp8aoNFRA8rcVE73bCFoeaI+8I9j16ovKBM1rRDm+VDS9RP3lUsbZmvgXwgl
 tviHHJJyE9uT/zgd46IHEKHCNxLgPuHLjIwqeTNrURKGhIk660FldYaAX0XXqMjcJtTY
 vSh1UKASLNamtgNecjXitmcgbrguvz/LXBz8++w8MLPp5nU38E8kVMFL1lC9oKkpmK3F
 ANT0Y7eZa2jiuOqeDcGRS3naZ5kwyW9gOknRV8Kbsvd4sk8ChpWI8zzSrkp+kg+hXL9e
 Reug==
X-Forwarded-Encrypted: i=1;
 AL+hErHFAq4pSZdf7ngrnPFdSjH6+nyQ4G96y1LZq/Mbu7w4WotwHloyv0s3aNpoxYZe9vRI6lj+7FE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFUugIpqtY+Vgc6kLDJq2/rdymzE/Iq/1iOwqX6xtWElTqYXypx
 5lbsRppruiciivz3q5i+7yGYn82QcHoAepCiuocUpu3MxIAjG7zgSL/MvOs/ozwPbb/A
X-Gm-Gg: AZFdTZc5y/lXDsWkTUZNAUSMYGMFjSK9nqoSiiGw0wsiFxVRXcdZ05ss6s+IVNbfWfV
 IewEi/MsIpyVlBSqfWGVW5EGugxVuWe6pnQVIVAMfJ2fUZvSs9jllJ6S/BdXSZi6SfnQt1KLaix
 6yaB6NR42ct+m/Rwxiej/4vCuw85jtyNcLl/MFLbsRcT5UwGFU5vyRmu/BVUOEp7AHtb7qQIMzJ
 zArfzvUw5kKaLMGylc+Ih0UgwF2PJE8gD2Y4uMj8DBv9e6RM/oBSIeBFee21NLJHJLPMqsvM0su
 vYAxecxn5W7H+Sb6ck/crYbL1UAYoxAuZ3I4GGtUM92muEUeVXHgAWQr8mnrRWK7+D+u8cbj2Uz
 yagfIK3dm/Qvj4CNyVzlDXgjEvWwHBVmsgDDv6js1lNq7Nwo4ohmTM5JPHG9QUrDphEp/g+baPi
 VAzhwpOleqDPVPAptE6+Qu7SHsAvCEmEUjaBxeYTHjsSavUKMuTrowS3Sxru4Pat1rUEhY3Xc3x
 Um5kyV+Wm/xogXnlmVTypO/LKlQ32qTZ1kHuwNZxNAjSls6hNGdp+VqB/4xbQTT1lgxrAoEpblE
 FGTkct1mUr/nX2uIO6dxH2bN4A/Va4o7
X-Received: by 2002:a05:6000:1cf:b0:4a6:d298:8328 with SMTP id
 ffacd0b85a97d-4e04d345afcmr9202444f8f.54.1796922824485; 
 Thu, 10 Dec 2026 09:13:44 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:f09f:6139:2ae:8d0d])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e023ca6bedsm15296843f8f.1.2026.12.10.09.13.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 09:13:43 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <jpeixoto@osyx.tech>
To: Guillaume La Roque <glaroque@baylibre.com>
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Julien Masson <jmasson@baylibre.com>, u-boot@lists.u-boot-project.org,
 Igor Opaniuk <igor.opaniuk@gmail.com>, Tom Rini <trini@konsulko.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>,
 Jan Kehren <jan.kehren@emteria.com>
Subject: Re: [PATCH 0/2] android: read into cache-aligned buffers only
Date: Thu, 10 Dec 2026 17:13:41 +0000
Message-ID: <20261210171341.441607-1-jpeixoto@osyx.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1f85b57e-6de8-4180-9c11-fd5ba2cb1dce@baylibre.com>
References: <1f85b57e-6de8-4180-9c11-fd5ba2cb1dce@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 18:20:24 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guillaume,

On 10/12/2026 16:09, Guillaume La Roque wrote:
> Probably your patches are good, but Assisted-by is not a tag accepted in
> U-Boot.
[...]
> Also, please do better settings in your Claude: your commit message is
> really too verbose.
> Some comments in the code were not needed too.

Fair points, sorry about that. v2 drops the tag, the messages are much
shorter and the comments are gone:
https://lore.kernel.org/r/20261210-android-dma-align-v2-0-dc68c1d9f974@gmail.com

Thanks,
João
