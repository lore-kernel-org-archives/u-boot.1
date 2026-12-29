Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC47606A682
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 15:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kpklofxL;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=QKgKy0j7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1DD3C60808;
	Tue, 29 Dec 2026 15:27:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hoM_bnEHieCS; Tue, 29 Dec 2026 15:27:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 60EB66080F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798558073;
	b=D+h7dves7+ciuujrBVmkFq0nbIxyA2k7IrNnrC7Hkmtp/KsgvM1+TxQM7YvuV/XBsJak
	 t7RP7CYicgCaouqCbFjZPRcXcm8LOjzlnfL9+AK+zisBfCYWFzeO+R6w1Cn/5GlpOTgD9
	 eXcdoHgkOPHFFjtq2B3Si+16F08+aIRi7f9XJDUFXW9oQw9LJMnOeq4lyJmJH9fr4PF0v
	 Gk19+eZDwyoTlcgWcFSk9GVBH5coUVaLIC0DwGsee3by9d1YmqtdqW4xNFulTIBRh6aJH
	 55KcAK4rV2NxH2WuSDWfO+4oCq2Miic7CItpXK4bpwjWcjEh3Oh3mD0KCOcH8Q3ukMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798558073;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=N5f+f0sMAo8EvHt9Z9vrIx3CyOK4/a2dxduOeYeT6Rw=;
	b=N5LAIyJvJkGNFlcUCV2iwq+kJTo4K0YeCNUzI6A6fYmZ0gxGArL3oA26nj0ScBY1v8r2
	 7+O3h887HNHnlG7aiTw5x45hLoYpLVHkbnMj68rbPH/h4KhSjLNi8wOFh7v+zfEjMu50P
	 EJXvqUxiRoCWPDzEL1cdMiR4Mpxra6+rYry0HmzrOTgmVIBRMt5knHgnsEDHnEKe8JEvW
	 e+Ab/3Jo70G2AElkHOGs4f2EMc41Qx/fmt4sr7Ga22tJSdt/6DsoKGyNDxBzEMXCfOnZh
	 yJsJRVXVb5Wv0FxPfZuzAi2ZopOQbhxhQdnIb0aRTvj93FFXU0eXbdd4sMBoxctTyiQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798558073;
	bh=N5f+f0sMAo8EvHt9Z9vrIx3CyOK4/a2dxduOeYeT6Rw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kpklofxLQC+es77T7lR6rhaTDrNNXby13x5Q545YGbncWp2Po7XRDjrYl1NnMTixp
	 tkkR6hM68pZGrWAyrFSktMhYwsIY8fln9KGs0swyr/v8F0IvkqBb7p1DkNKjctNLJB
	 dPa0jvkf52FNgqFVn8Xs9w7xq/wurKzxAFGLqo3XEIvvPNNTlaoe52NkCQ2V2haTV6
	 Iog3H3KrjthKbdjpWvYHlpTUJNXZoVIBL+SwMadhuo1GvetqG2iJmcxHrLl/Lvg4cE
	 8y0XtTXNFYchvD6882Zj1SVMUegly36QbiXbX91QISEDNKifcpLwWMf4AkPGYVLPQX
	 7nNdDvjSTEqQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 60EB66080F;
	Tue, 29 Dec 2026 15:27:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 27C3D9D5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0D919403C5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wGQVUxHOQFxI for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 15:27:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 51482403B2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=QKgKy0j7
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 51482403B2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 15:27:44 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-75badb9eb0fso134103eaf.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 07:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798558064; x=1799162864;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=N5f+f0sMAo8EvHt9Z9vrIx3CyOK4/a2dxduOeYeT6Rw=;
 b=QKgKy0j7neINNAo6zMdPdSnX+PibMd8CSfNoFGoPyQxtis7yKEr7e9GYjdkV7bVBDF
 XfNHSYO/Z7X75DWA879YrASP/6hWLOGcAl4qfc+PxT4eyFW4LitXnxkxGnTtKurrudgU
 9j01d+dQR+Xtzn/SnDkZ669YFS0TcQkyRjKcs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798558064; x=1799162864;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=N5f+f0sMAo8EvHt9Z9vrIx3CyOK4/a2dxduOeYeT6Rw=;
 b=YYAfNRB8I2H1I9OprK9gDbF8A4biEdFCCth7RvOrRz1e45ALWmORNpKiOUPzilzcAH
 8muDCdaUYj9HwKM8+10EP0lCx2Rr1LGSwBqbL3HPs1NOlzVb1Pg4S6dmregaCg9S/qVe
 aIKmLUPSUSqq0ZWggajbzSTyBzT3EZ5m2Lw9i9Pu7kaO+dsRWRciq7slIskVlwHFPW9P
 2i/Vx6uL8fSBgPV8dNzl66D76kFKccK+2fgrM+OVqBFLD/tBKsdkV4K8IOO/GB5mME5f
 /dTdpyhN1xbAJMP9VwvUCPc3dWiw7GIo4WZrC/DerNKPrzmN2m0vl4NDerzJ4NreWlw0
 OkZQ==
X-Gm-Message-State: AB4q+uHKBSqGFuNJrT2E5UpHmZEQTO1m19o5BFKZf9fevG68eHNh56DO
 h1lvEdnv02kldgyu+jjytprwBHmOI+3hIGTs0z3WlEYjBEnIpcIkUeYRp3zhFYt5AFg=
X-Gm-Gg: AZFdTZcWsvZpTErvXfHzFXiXFlWLFg+7fX70Ipa7Idcwv7Ei+RTn40BGbksHAxHmRTi
 yH9PIgJ4oozSV3Zz5R4bK76iG580uIypPia5XeFSa/cPJ4J9JkzybPD20lmbfMQpfKzSKmwXJ1L
 ES4ZsEUxT7E4xXJ/vSy/QHC/JadHuJ167uiWJ755H7Ny05u7/jYoB9KoDxlCjZsr4IPi1Siy+97
 W6+95Pu0O8JYL3K7cXdcrgmpEjl5kuAvAwtJldqlEhfYSEp2/gZ6Nu1Ljjhxn2w1dgs7Frm4NN3
 +O2YQl7X37H2W3cjttfVqRq3yzlcQqCHe80WlQUcZw8n9oXKN1hz5GtKIcymdzOmobUxpuZpdC8
 BB8iKxuPkd03/pQ+6PeQlJ+Q7O9/11VJtGPuH0fsmO19XpOs9viZSQMMBTgr8OGe41KbGiwSFHV
 xQPzdWkAgxxXAJIRTjinKjtr4d0KssugTPmDNwUzW6Q/pWHVxbxbnjrpyLJC558sQE1IU82QZBR
 TLYwOJZoSCEadaYZO975uTk65G6NVJJ0mKIeZ5JVhWLrw3Ivq4RJCDc3JBH0dshZ/rFjs1qFvWB
 eT6CfWqFi7AAGEFyJ2Zrp97Bfm/LnEgOu4ecktCRisT5JsoSLr1YocQlMOeY2TFXjM8IZ9sV8op
 8Xwg/368W1f4Q8dAK0yWXlyg6YJ/rqRoFPYoKYmhjjW1uqz3NLO/OmDOqWTjFgxPN6zBlNNdRO3
 eHEVKN3O1osd8jDWThwRoLC/vdf05QdoZVM/VWQulT/sN6Xk9kSr0=
X-Received: by 2002:a05:6820:1c96:b0:757:e6c6:24bc with SMTP id
 006d021491bc7-757e6c624e8mr3055782eaf.0.1798558064057; 
 Tue, 29 Dec 2026 07:27:44 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e6b8164fcsm23129774eaf.13.2026.12.29.07.27.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:27:43 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, iakov <iakov@iakov.de>
Cc: Mark Kettenis <kettenis@openbsd.org>, Janne Grunau <j@jannau.net>, 
 Peng Fan <peng.fan@nxp.com>, Ye Li <ye.li@nxp.com>
In-Reply-To: <ad93be56-7d0f-ef0f-6c46-3c0d3bca337a@iakov.de>
References: <ad93be56-7d0f-ef0f-6c46-3c0d3bca337a@iakov.de>
Subject: Re: [PATCH] iommu: Fix IOMMU setup for PCI devices without a DT node
Message-Id: <179855806293.3959964.15167772218594034721.b4-ty@konsulko.com>
Date: Tue, 29 Dec 2026 09:27:42 -0600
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

On Sat, 12 Dec 2026 01:55:31 +0100, iakov wrote:

> Commit efc9be77d851 ("iommu: Validate device tree node in
> dev_iommu_enable") returns early for devices without a device tree
> node. PCI devices found by bus enumeration have no node, so the
> iommu-map lookup in dev_pci_iommu_enable() is never reached and these
> devices are left without an IOMMU.
> 
> On Apple silicon this breaks the PCIe xHCI controller (ASMedia ASM2142)
> behind the type-A ports: its DART is never set up, every DMA faults
> and no USB device on those ports is detected.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] iommu: Fix IOMMU setup for PCI devices without a DT node
      commit: e5e7d5ac7864c74b8b167b39e787fec245ec19f7
-- 
Tom


